import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/meals/data/datasources/guest_meals_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/mark_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_local_datasource.dart';
import 'package:meal_mark/features/meals/data/repositories/guest_meals_repository_impl.dart';
import 'package:meal_mark/features/meals/data/repositories/mark_repository_impl.dart';
import 'package:meal_mark/features/meals/data/repositories/meal_repository_impl.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';

void main() {
  final today = DateTime.utc(2026, 12, 30);
  const sharma = Vendor(
    id: 'sharma',
    name: 'Sharma Tiffin',
    color: VendorColor.orange,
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
  late GuestMealsRepositoryImpl guest;

  setUp(() {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    meals = MealRepositoryImpl(MealLocalDataSource(database));
    marks = MarkRepositoryImpl(MarkLocalDataSource(database));
    guest = GuestMealsRepositoryImpl(GuestMealsLocalDataSource(database));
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
        const gupta = Vendor(id: 'g', name: 'Gupta', color: VendorColor.green);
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
      await marks.saveMark(eaten);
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

    Future<List<MarkChange>> history() =>
        marks.watchHistory('lunch', today).first;

    test('keep every change, newest first', () async {
      final cleared = eaten.copyWith(status: MarkStatus.cleared);
      await marks.saveMark(eaten);
      await marks.saveMark(cleared);

      expect((await marksOf('1')).single, cleared);
      expect(
        [for (final change in await history()) change.mark],
        [cleared, eaten],
      );
    });

    test('can lose their vendor', () async {
      await marks.saveMark(eaten);
      await marks.saveMark(eaten.copyWith(vendorId: null));

      expect((await marksOf('1')).single.vendorId, isNull);
    });

    test('add no history without a real change', () async {
      await marks.saveMark(eaten.copyWith(status: MarkStatus.cleared));
      await marks.saveMark(eaten);
      await marks.saveMark(eaten);

      expect(await history(), hasLength(1));
    });

    test('are cleared only once', () async {
      await marks.saveMark(eaten.copyWith(halfPlates: 3));
      await marks.saveMark(
        eaten.copyWith(status: MarkStatus.cleared, halfPlates: 3),
      );
      await marks.saveMark(eaten.copyWith(status: MarkStatus.cleared));

      expect(await history(), hasLength(2));
    });

    test('take an optional reason, which can be removed', () async {
      await marks.saveMark(eaten.copyWith(status: MarkStatus.skipped));
      final id = (await history()).single.id;

      await marks.saveReason(id, ChangeReason.other, note: 'Fasting');
      final change = (await history()).single;
      expect((change.reason, change.note), (ChangeReason.other, 'Fasting'));

      await marks.saveReason(id, null);
      expect((await history()).single.reason, isNull);
    });
  });

  group('a guest who signs in', () {
    test('keeps their meals and marks', () async {
      await setUpFor(Guest.id);
      await marks.saveMark(eaten);
      await guest.moveToEmptyAccount('1');

      expect(await mealsOf('1'), [lunch, dinner]);
      expect(await marksOf('1'), [eaten]);
      expect(await mealsOf(Guest.id), isEmpty);
      expect(await guest.watchHasMeals().first, isFalse);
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
      final active = (await mealsOf('1')).where((meal) => !meal.isArchived);
      expect(active, [lunch, dinner]);
      expect(await guest.watchHasMeals().first, isFalse);
    });

    test('can keep the meals of the account', () async {
      await meals.saveMeal('1', dinner);
      await meals.saveMeal(Guest.id, dinner.copyWith(id: 'guest dinner'));
      await guest.dismiss();

      expect(await mealsOf('1'), [dinner]);
      expect(await guest.watchHasMeals().first, isFalse);
    });
  });
}
