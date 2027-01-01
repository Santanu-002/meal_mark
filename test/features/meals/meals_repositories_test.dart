import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/services/preferences/app_preferences.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_settings_local_datasource.dart';
import 'package:meal_mark/features/meals/data/repositories/guest_meals_repository_impl.dart';
import 'package:meal_mark/features/meals/data/repositories/holiday_repository_impl.dart';
import 'package:meal_mark/features/meals/data/repositories/mark_repository_impl.dart';
import 'package:meal_mark/features/meals/data/repositories/meal_repository_impl.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/label_color.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_settings.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';

import '../../local_data_sources.dart';

void main() {
  final today = DateTime.utc(2026, 12, 30);
  const sharma = Vendor(
    id: 'sharma',
    name: 'Sharma Tiffin',
    color: LabelColor.orange,
  );
  final lunch = Meal(
    id: 'lunch',
    name: 'Lunch',
    icon: MealIcon.lunch,
    startsOn: today,
  ).withVendor('sharma');
  final dinner = Meal(
    id: 'dinner',
    name: 'Dinner',
    icon: MealIcon.dinner,
    startsOn: today,
  );
  final eaten = MealMark(
    mealId: 'lunch',
    date: today,
    status: MarkStatus.eaten,
    halfPlates: 2,
    vendorId: 'sharma',
  );
  late MealRepositoryImpl meals;
  late MarkRepositoryImpl marks;
  late MealSettingsLocalDataSource settings;
  late HolidayRepositoryImpl holidays;
  late GuestMealsRepositoryImpl guest;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    settings = MealSettingsLocalDataSource(
      AppPreferences(await SharedPreferences.getInstance()),
    );
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    meals = MealRepositoryImpl(database.mealSource);
    marks = MarkRepositoryImpl(
      database.markSource,
      database.mealSource,
      database.holidaySource,
    );
    holidays = HolidayRepositoryImpl(database.holidaySource);
    guest = GuestMealsRepositoryImpl(database.guestMealsSource, settings);
  });

  Future<void> setUpFor(String ownerId) async {
    final result = await meals.saveSetup(
      ownerId,
      meals: [lunch, dinner],
      vendors: [sharma],
    );
    expect(result.isRight(), isTrue);
  }

  Future<List<Meal>> mealsOf(String ownerId) => meals.watchMeals(ownerId).first;

  Future<List<MealMark>> marksOf(String ownerId) =>
      marks.watchMarks(ownerId, from: today, to: today).first;

  group('meals', () {
    test('are kept per owner, in order', () async {
      await setUpFor('1');

      expect(await mealsOf('1'), [lunch, dinner]);
      expect(await meals.watchVendors('1').first, [sharma]);
      expect(await mealsOf('2'), isEmpty);
    });

    test('keep the color the user gives them, until it is removed', () async {
      Future<LabelColor?> colorAfterSaving(Meal meal) async {
        await meals.saveMeal('1', meal);
        return (await meals.watchMeals('1').first).single.color;
      }

      final pink = dinner.copyWith(color: LabelColor.pink);
      expect(await colorAfterSaving(dinner), isNull);
      expect(await colorAfterSaving(pink), LabelColor.pink);
      expect(await colorAfterSaving(dinner), isNull);
    });

    test('keep their place when edited, and can be reordered', () async {
      await setUpFor('1');
      final renamed = lunch.copyWith(name: 'Thali');
      await meals.saveMeal('1', renamed);
      expect(await mealsOf('1'), [renamed, dinner]);

      await meals.reorderMeals(['dinner', 'lunch']);
      expect(await mealsOf('1'), [dinner, renamed]);
    });

    test(
      'save a vendor together with the days and times it provides',
      () async {
        await setUpFor('1');
        const gupta = Vendor(id: 'g', name: 'Gupta', color: LabelColor.green);
        final changed = dinner.withTimesFrom('g', {1: 1200, 3: 1230});
        await meals.saveVendor('1', gupta, meals: [changed]);
        expect((await mealsOf('1')).last, changed);

        final cleared = changed.withTimesFrom('g', {});
        await meals.saveMeal('1', cleared);
        expect((await mealsOf('1')).last, cleared);
      },
    );

    test('lose a vendor that is archived, but their marks do not', () async {
      await setUpFor('1');
      await marks.saveMarks([eaten]);
      await meals.archiveVendor('sharma');

      expect((await meals.watchVendors('1').first).single.isArchived, isTrue);
      expect((await mealsOf('1')).first.usualVendorId, isNull);
      expect((await marksOf('1')).single.vendorId, 'sharma');
    });

    test('report a failure when nothing could be saved', () async {
      final result = await meals.saveMeal('1', lunch);

      expect(result.isLeft(), isTrue, reason: 'its vendor does not exist');
      expect(await mealsOf('1'), isEmpty);
    });
  });

  group('marks', () {
    setUp(() => setUpFor('1'));

    Future<List<MarkChange>> history() => marks.watchHistory('1', today).first;

    test('keep every change, newest first', () async {
      final cleared = eaten.copyWith(status: MarkStatus.cleared);
      await marks.saveMarks([eaten]);
      await marks.saveMarks([cleared]);

      expect((await marksOf('1')).single, cleared);
      expect(
        [for (final change in await history()) change.mark],
        [cleared, eaten],
      );
    });

    test('are saved many at once, each with its own history', () async {
      final yesterday = eaten.copyWith(date: today.plusDays(-1));
      await marks.saveMarks([yesterday, eaten]);
      await marks.saveMarks([
        yesterday,
        eaten.copyWith(status: MarkStatus.skipped),
      ]);

      expect(await history(), hasLength(2));
      expect(await marks.watchHistory('1', yesterday.date).first, hasLength(1));
      expect(await marks.watchHistory('2', today).first, isEmpty);
    });

    test('of other dates do not send the same list again', () async {
      final lists = <List<MealMark>>[];
      final subscription = marks
          .watchMarks('1', from: today, to: today)
          .listen(lists.add);
      addTearDown(subscription.cancel);
      await marks.saveMarks([eaten]);
      await pumpEventQueue();
      final count = lists.length;

      await marks.saveMarks([eaten.copyWith(date: today.plusDays(-1))]);
      await pumpEventQueue();
      expect(lists.last, [eaten]);
      expect(lists, hasLength(count));
    });

    test('can lose their vendor', () async {
      await marks.saveMarks([eaten]);
      await marks.saveMarks([eaten.copyWith(vendorId: null)]);

      expect((await marksOf('1')).single.vendorId, isNull);
    });

    test('add no history without a real change', () async {
      await marks.saveMarks([eaten.copyWith(status: MarkStatus.cleared)]);
      await marks.saveMarks([eaten]);
      await marks.saveMarks([eaten]);

      expect(await history(), hasLength(1));
    });

    test('are cleared only once', () async {
      await marks.saveMarks([eaten.copyWith(halfPlates: 3)]);
      await marks.saveMarks([
        eaten.copyWith(status: MarkStatus.cleared, halfPlates: 3),
      ]);
      await marks.saveMarks([eaten.copyWith(status: MarkStatus.cleared)]);

      expect(await history(), hasLength(2));
    });

    test('take an optional reason, which can be removed', () async {
      await marks.saveMarks([eaten.copyWith(status: MarkStatus.skipped)]);
      final id = (await history()).single.id;

      await marks.saveReason(id, ChangeReason.other, note: 'Fasting');
      final change = (await history()).single;
      expect((change.reason, change.note), (ChangeReason.other, 'Fasting'));

      await marks.saveReason(id, null);
      expect((await history()).single.reason, isNull);
    });
  });

  group('automatic marking', () {
    final now = DateTime(2026, 12, 30, 14);
    final automatic = lunch
        .copyWith(startsOn: DateTime.utc(2026))
        .markedFrom(DateTime(2026, 12, 20));

    setUp(() => meals.saveSetup('1', meals: [automatic], vendors: [sharma]));

    Future<List<MealMark>> unconfirmed() => marks.watchUnconfirmed('1').first;

    test('keeps a long gap out until the user answers', () async {
      await marks.catchUp('1', now);

      expect(await unconfirmed(), hasLength(10));
      expect((await marksOf('1')).single.status, MarkStatus.eaten);
      expect((await mealsOf('1')).single.autoFrom, DateTime(2026, 12, 30));
      final gapDate = (await unconfirmed()).first.date;
      expect(await marks.watchHistory('1', gapDate).first, isEmpty);

      await marks.saveMarks([
        for (final mark in await unconfirmed())
          mark.copyWith(status: MarkStatus.skipped, isAutomatic: false),
      ], reason: ChangeReason.away);
      expect(await unconfirmed(), isEmpty);
      final history = await marks.watchHistory('1', gapDate).first;
      expect(history.single.reason, ChangeReason.away);
    });

    test('remembers when a mark was due, not when it was saved', () async {
      Future<List<DateTime>> changes(DateTime date) async => [
        for (final change in await marks.watchHistory('1', date).first)
          change.changedAt,
      ];
      final short = automatic.copyWith(autoFrom: DateTime(2026, 12, 29));
      await meals.saveSetup(
        '2',
        meals: [short.copyWith(id: 'x')],
        vendors: [],
      );
      await marks.catchUp('2', now);
      final history = await marks.watchHistory('2', today.plusDays(-1)).first;
      expect(history.single.changedAt, DateTime(2026, 12, 29, 13, 30));

      // It was due before the user moved it, so it comes right after that.
      final before = DateTime.now().subtract(const Duration(seconds: 2));
      await marks.saveMarks([
        eaten.copyWith(status: MarkStatus.planned, minute: 9 * 60),
      ]);
      await marks.catchUp('1', now);
      final [marked, moved] = await changes(today);
      expect(moved.isAfter(before), isTrue);
      expect(marked.isBefore(moved), isFalse);
    });

    test('does not mark again what the user cleared', () async {
      await marks.catchUp('1', now);
      final eaten = (await marksOf('1')).single;
      await marks.saveMarks([
        eaten.copyWith(status: MarkStatus.cleared, isAutomatic: false),
      ]);
      await marks.catchUp('1', now);

      expect((await marksOf('1')).single.status, MarkStatus.cleared);
      expect(await marks.watchHistory('1', today).first, hasLength(2));
    });

    test('finds the marks made by the app', () async {
      await marks.catchUp('1', now);
      Future<int> count() async {
        final result = await marks.getAutomaticMarks(
          '1',
          from: today,
          to: today,
        );
        return result.getOrElse((failure) => throw failure).length;
      }

      expect(await count(), 1);
      await marks.saveMarks([
        (await marksOf('1')).single.copyWith(isAutomatic: false),
      ]);
      expect(await count(), 0);
    });

    test('still marks a meal that was skipped and restored before', () async {
      final tomorrow = DateTime.now().add(const Duration(days: 1));
      final mark = eaten.copyWith(
        date: DateTime.utc(tomorrow.year, tomorrow.month, tomorrow.day),
        status: MarkStatus.skipped,
      );
      Future<List<MealMark>> saved() =>
          marks.watchMarks('1', from: mark.date, to: mark.date).first;
      await marks.saveMarks([mark]);
      expect(await saved(), [mark]);

      await marks.saveMarks([mark.copyWith(status: MarkStatus.cleared)]);
      expect(await saved(), isEmpty);
      expect(await marks.watchHistory('1', mark.date).first, hasLength(2));
    });

    test('does not mark today by a plan that changed after the meal', () async {
      final evening = DateTime(2026, 12, 30, 18);
      final off = automatic.withTimes({DateTime.monday: 780});
      await meals.saveMeal('1', off);
      await marks.catchUp('1', evening, isPlanChanging: true);
      await meals.saveMeal('1', automatic);
      await marks.catchUp('1', evening);

      expect(await marksOf('1'), isEmpty);
    });

    test('is not taken back by a form that was open for long', () async {
      await marks.catchUp('1', now);
      await meals.saveMeal('1', automatic.copyWith(name: 'Thali'));

      final saved = (await mealsOf('1')).single;
      expect((saved.name, saved.autoFrom), ('Thali', DateTime(2026, 12, 30)));
    });

    test('forgets a change for one date once it is undone', () async {
      final planned = eaten.copyWith(status: MarkStatus.planned, minute: 660);
      await marks.saveMarks([planned]);
      await marks.saveMarks([planned.copyWith(status: MarkStatus.cleared)]);

      expect(await marksOf('1'), isEmpty);
    });

    test('forgets a vendor that is archived in what is planned', () async {
      await marks.saveMarks([eaten.copyWith(status: MarkStatus.planned)]);
      await meals.archiveVendor('sharma');

      expect((await marksOf('1')).single.vendorId, isNull);
    });

    test('can be turned off', () async {
      await meals.saveMeal('1', automatic.copyWith(autoFrom: null));
      await marks.catchUp('1', now);

      expect((await mealsOf('1')).single.isAutomatic, isFalse);
      expect(await marksOf('1'), isEmpty);
    });
  });

  group('days off', () {
    final rules = [
      HolidayRule(
        id: '1',
        dates: HolidayDates.range(from: today),
      ),
      const HolidayRule(
        id: '2',
        dates: HolidayDates.monthly(weekday: 6, weeks: {2, 4}),
        vendorId: 'sharma',
      ),
      HolidayRule(
        id: '3',
        dates: HolidayDates.alternate(from: today),
        mealId: 'lunch',
        minute: 900,
      ),
    ];

    Future<List<HolidayRule>> rulesOf(String ownerId) =>
        holidays.watchRules(ownerId).first;

    setUp(
      () => meals.saveSetup(
        Guest.id,
        meals: [lunch],
        vendors: [sharma],
        rules: rules,
      ),
    );

    test('are kept, changed and removed', () async {
      expect(await rulesOf(Guest.id), rules);

      final ended = rules.first.copyWith(
        dates: HolidayDates.range(from: today, to: today),
      );
      await holidays.saveRule(Guest.id, ended);
      await holidays.removeRule('2');
      expect(await rulesOf(Guest.id), [ended, rules.last]);
    });

    test('go with their meal or vendor', () async {
      await meals.archiveMeal('lunch');
      await meals.archiveVendor('sharma');

      expect(await rulesOf(Guest.id), [rules.first]);
    });

    test('move to the account of a guest', () async {
      await guest.moveToEmptyAccount('1');

      expect(await rulesOf('1'), rules);
      expect(await rulesOf(Guest.id), isEmpty);
    });
  });

  group('a guest who signs in', () {
    test('keeps their meals and marks', () async {
      await setUpFor(Guest.id);
      await marks.saveMarks([eaten]);
      await guest.moveToEmptyAccount('1');

      expect(await mealsOf('1'), [lunch, dinner]);
      expect(await marksOf('1'), [eaten]);
      expect(await mealsOf(Guest.id), isEmpty);
      expect(await guest.watchHasMeals().first, isFalse);
    });

    test('keeps their settings, unless the account has its own', () async {
      const byHand = MealSettings(hasChosenMarking: true);
      await settings.saveSettings(Guest.id, byHand);
      await setUpFor(Guest.id);
      await guest.moveToEmptyAccount('1');
      expect(settings.getSettings('1'), byHand);

      const own = MealSettings(view: CalendarView.week);
      await settings.saveSettings('2', own);
      await settings.copySettings(from: Guest.id, to: '2');
      expect(settings.getSettings('2'), own);
    });

    test('replaces everything of the account, as it was', () async {
      const byHand = MealSettings(hasChosenMarking: true);
      await settings.saveSettings(Guest.id, byHand);
      await settings.saveSettings('1', const MealSettings());
      await setUpFor('1');
      await marks.saveMarks([eaten]);
      final early = dinner
          .copyWith(id: 'early')
          .markedFrom(DateTime(2026))
          .withVendor(null);
      await meals.saveMeal(Guest.id, early);
      await guest.replaceAccountMeals('1');

      expect(await mealsOf('1'), [early]);
      expect(await marksOf('1'), isEmpty);
      expect(settings.getSettings('1'), byHand);
    });

    test('chooses when the account has meals too', () async {
      final tea = Meal(
        id: 'tea',
        name: 'Tea',
        icon: MealIcon.drink,
        startsOn: today,
      );
      await meals.saveMeal('1', tea);
      await setUpFor(Guest.id);
      await guest.moveToEmptyAccount('1');
      expect(await mealsOf('1'), [tea]);
      expect(await guest.watchHasMeals().first, isTrue);

      await guest.replaceAccountMeals('1');
      expect(await mealsOf('1'), [lunch, dinner]);
      expect(await guest.watchHasMeals().first, isFalse);
    });

    test('can keep the meals of the account', () async {
      await meals.saveMeal('1', dinner);
      await meals.saveMeal(Guest.id, dinner.copyWith(id: 'guest dinner'));
      await guest.dismiss();

      expect(await mealsOf('1'), [dinner]);
      expect(await mealsOf(Guest.id), isEmpty);
      expect(await guest.watchHasMeals().first, isFalse);
    });
  });
}
