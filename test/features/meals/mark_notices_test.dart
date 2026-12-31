import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/mark_notices.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';

void main() {
  // A Wednesday.
  final today = DateTime.utc(2026, 12, 30);
  final reminder = OpenAppNotice(DateTime(2027, 1, 6, 8));

  Meal meal(String name, {int? minute, int delay = 30}) => Meal(
    id: name,
    name: name,
    icon: MealIcon.lunch,
    startsOn: DateTime.utc(2026),
    autoFrom: DateTime(2026, 12, 30),
    autoDelay: delay,
    notifiesWhenMarked: true,
  ).withTimes({for (var day = 1; day <= 7; day++) day: minute});

  final lunch = meal('Lunch', minute: 13 * 60);

  List<MarkNotice> find(
    List<Meal> meals, {
    List<MealMark> marks = const [],
    List<HolidayRule> rules = const [],
  }) => findMarkNotices(
    MealPlan(meals: meals, marks: marks, rules: rules, today: today),
  );

  MealMark mark(
    MarkStatus status, {
    bool isAutomatic = false,
    int minute = 780,
    int daysAgo = 0,
  }) => MealMark(
    mealId: 'Lunch',
    date: today.plusDays(-daysAgo),
    status: status,
    halfPlates: 2,
    minute: minute,
    isAutomatic: isAutomatic,
  );

  MealsMarkedNotice notice(DateTime at, {int day = 30, List<String>? meals}) =>
      MealsMarkedNotice(
        at,
        date: DateTime.utc(2026, 12, day),
        meals: meals ?? ['Lunch'],
      );

  test('tells about seven days, then asks to open the app', () {
    expect(find([lunch]), [
      for (var day = 30; day < 37; day++)
        notice(DateTime(2026, 12, day, 13, 30), day: day),
      reminder,
    ]);
  });

  test('says nothing unless the user asked for it', () {
    expect(find([lunch.copyWith(notifiesWhenMarked: false)]), isEmpty);
    expect(find([lunch.copyWith(autoFrom: null)]), isEmpty);
    expect(find([lunch.copyWith(isArchived: true)]), isEmpty);
  });

  test('leaves out days off', () {
    final rule = HolidayRule(
      id: 'away',
      dates: HolidayDates.range(from: today.plusDays(1)),
    );
    expect(find([lunch], rules: [rule]), [
      notice(DateTime(2026, 12, 30, 13, 30)),
      reminder,
    ]);

    final always = rule.copyWith(dates: HolidayDates.range(from: today));
    expect(find([lunch], rules: [always]), isEmpty);
  });

  test('follows a change for one date', () {
    final moved = mark(MarkStatus.planned, minute: 15 * 60);
    expect(
      find([lunch], marks: [moved]).first,
      notice(DateTime(2026, 12, 30, 15, 30)),
    );
  });

  test('is silent about what the user marked', () {
    for (final status in [
      MarkStatus.eaten,
      MarkStatus.skipped,
      MarkStatus.cleared,
    ]) {
      expect(find([lunch], marks: [mark(status)]), hasLength(7));
    }
  });

  test('keeps the notice of a meal that was just marked', () {
    final marks = [mark(MarkStatus.eaten, isAutomatic: true)];
    expect(
      find([lunch], marks: marks).first,
      notice(DateTime(2026, 12, 30, 13, 30)),
    );
  });

  test('tells at once about meals of the same time', () {
    final notices = find([lunch, meal('Fruit', minute: 12 * 60, delay: 90)]);
    expect(
      notices.first,
      notice(DateTime(2026, 12, 30, 13, 30), meals: ['Lunch', 'Fruit']),
    );
    expect(notices, hasLength(8));
  });

  test('waits until the morning for a meal without a time', () {
    final untimed = meal('Lunch').copyWith(autoFrom: DateTime(2026, 12, 30, 7));
    expect(find([untimed]).first, notice(DateTime(2026, 12, 31, 8)));
    // Marked at midnight, before the user is up.
    final marks = [mark(MarkStatus.eaten, isAutomatic: true, daysAgo: 1)]
        .map((mark) => mark.copyWith(minute: null))
        .toList();
    expect(
      find([meal('Lunch')], marks: marks).first,
      notice(DateTime(2026, 12, 30, 8), day: 29),
    );
  });

  test('tells about a late dinner after midnight', () {
    expect(
      find([meal('Lunch', minute: 23 * 60 + 45)]).first,
      notice(DateTime(2026, 12, 31, 0, 15)),
    );
  });
}
