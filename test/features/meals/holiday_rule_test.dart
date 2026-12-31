import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';

void main() {
  group('dates', () {
    test('of a range include both ends', () {
      final dates = HolidayDates.range(
        from: DateTime.utc(2026, 12, 30),
        to: DateTime.utc(2027, 1, 2),
      );

      expect(dates.includes(DateTime.utc(2026, 12, 29)), isFalse);
      expect(dates.includes(DateTime.utc(2026, 12, 30)), isTrue);
      expect(dates.includes(DateTime.utc(2027, 1, 2)), isTrue);
      expect(dates.includes(DateTime.utc(2027, 1, 3)), isFalse);
    });

    test('of an open range never end', () {
      final dates = HolidayDates.range(from: DateTime.utc(2026, 12, 30));

      expect(dates.includes(DateTime.utc(2028)), isTrue);
    });

    test('can be some weeks of the month, even a fifth', () {
      const dates = HolidayDates.monthly(
        weekday: DateTime.saturday,
        weeks: {2, 5},
      );
      // The Saturdays of January 2027.
      final off = [
        2,
        9,
        16,
        23,
        30,
      ].where((day) => dates.includes(DateTime.utc(2027, 1, day)));

      expect(off, [9, 30]);
      expect(dates.includes(DateTime.utc(2027, 1, 10)), isFalse);
    });

    test('can be every second week, across a new year', () {
      final dates = HolidayDates.alternate(from: DateTime.utc(2026, 12, 26));

      expect(dates.includes(DateTime.utc(2027, 1, 2)), isFalse);
      expect(dates.includes(DateTime.utc(2027, 1, 9)), isTrue);
      expect(dates.includes(DateTime.utc(2026, 12, 12)), isFalse);
    });
  });

  group('the plan', () {
    final date = DateTime.utc(2026, 12, 30);
    final dates = HolidayDates.range(from: date, to: date);
    final off = HolidayRule(id: 'off', dates: dates);
    final late = HolidayRule(
      id: 'late',
      dates: dates,
      mealId: 'lunch',
      minute: 15 * 60,
    );
    final lunch = Meal(
      id: 'lunch',
      name: 'Lunch',
      icon: MealIcon.lunch,
      startsOn: DateTime.utc(2026),
    ).withUsualTimes().withVendor('a');

    DayMeal resolve(
      List<HolidayRule> rules, [
      List<MealMark> marks = const [],
    ]) => MealPlan(
      meals: [lunch],
      marks: marks,
      rules: rules,
      today: date,
    ).on(date).single;

    test('is off, or at another time', () {
      expect(resolve([off]).state, DayMealState.off);
      expect(resolve([late]).minute, 15 * 60);
    });

    test('is off when one rule says so and another moves it', () {
      expect(resolve([off, late]).state, DayMealState.off);
      expect(resolve([late, off]).state, DayMealState.off);
    });

    test('follows a vendor only on the days it provides', () {
      final holiday = off.copyWith(vendorId: 'a');

      expect(resolve([holiday]).state, DayMealState.off);
      expect(
        resolve([off.copyWith(vendorId: 'b')]).state,
        DayMealState.upcoming,
      );
    });

    test('keeps a substitute for that date', () {
      final substitute = MealMark(
        mealId: 'lunch',
        date: date,
        status: MarkStatus.planned,
        halfPlates: 2,
        vendorId: 'b',
      );
      final result = resolve([off.copyWith(vendorId: 'a')], [substitute]);

      expect(result.state, DayMealState.upcoming);
      expect(result.vendorId, 'b');
      expect(result.isPlanned, isTrue);
    });

    test('finds the next meal after the days off', () {
      final plan = MealPlan(
        meals: [lunch],
        marks: const [],
        rules: [off],
        today: date,
      );

      expect(
        plan.nextAfter(DateTime(2026, 12, 30, 9))?.date,
        DateTime.utc(2026, 12, 31),
      );
    });
  });
}
