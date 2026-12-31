import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/auto_marker.dart';

void main() {
  // A Wednesday, at two in the afternoon.
  final now = DateTime(2026, 12, 30, 14);
  final today = DateTime.utc(2026, 12, 30);
  DateTime daysAgo(int days) => today.subtract(Duration(days: days));
  DateTime morningOf(int daysAgo) => DateTime(2026, 12, 30 - daysAgo);

  final lunch = Meal(
    id: 'lunch',
    name: 'Lunch',
    icon: MealIcon.lunch,
    startsOn: DateTime.utc(2026),
    autoFrom: morningOf(0),
  ).withUsualTimes();

  CatchUp run(
    Meal meal, {
    List<MealMark> marks = const [],
    List<HolidayRule> rules = const [],
    DateTime? at,
  }) => AutoMarker(
    meals: [meal],
    marks: marks,
    rules: rules,
    now: at ?? now,
  ).run();

  List<DateTime> datesOf(CatchUp result) => [
    for (final mark in result.marks.keys) mark.date,
  ];

  MealMark mark(MarkStatus status, {int? minute}) => MealMark(
    mealId: 'lunch',
    date: today,
    status: status,
    halfPlates: 3,
    vendorId: 'b',
    minute: minute,
  );

  test('marks a meal once its delay is over', () {
    final early = run(lunch, at: DateTime(2026, 12, 30, 13, 29));
    expect(early.marks, isEmpty);
    expect(early.nextDue, DateTime(2026, 12, 30, 13, 30));

    final result = run(lunch, at: DateTime(2026, 12, 30, 13, 30));
    expect(result.marks.keys.single.status, MarkStatus.eaten);
    expect(result.marks.keys.single.isAutomatic, isTrue);
    expect(result.marks.keys.single.minute, 13 * 60);
    expect(result.nextDue, isNull);
  });

  test('leaves meals marked by hand and archived ones alone', () {
    expect(run(lunch.copyWith(autoFrom: null)).marks, isEmpty);
    expect(run(lunch.copyWith(isArchived: true)).marks, isEmpty);
  });

  test('does not mark a meal from before it was turned on', () {
    final meal = lunch.copyWith(autoFrom: DateTime(2026, 12, 30, 13, 10));

    expect(run(meal).marks, isEmpty);
    expect(run(meal).autoFrom, isEmpty);
  });

  test('never replaces what was marked, even if it was cleared', () {
    for (final status in [
      MarkStatus.eaten,
      MarkStatus.skipped,
      MarkStatus.cleared,
      MarkStatus.unconfirmed,
    ]) {
      expect(run(lunch, marks: [mark(status)]).marks, isEmpty);
    }
  });

  test('uses a change for that date', () {
    final early = run(lunch, marks: [mark(MarkStatus.planned, minute: 900)]);
    expect(early.marks, isEmpty);

    final result = run(lunch, marks: [mark(MarkStatus.planned, minute: 720)]);
    expect(result.marks.keys.single.halfPlates, 3);
    expect(result.marks.keys.single.vendorId, 'b');
  });

  test('marks a meal that moved to earlier today', () {
    final marks = run(lunch, at: DateTime(2026, 12, 30, 12)).marks;
    expect(marks, isEmpty);

    final moved = lunch.withTimes({DateTime.wednesday: 9 * 60});
    expect(run(moved, at: DateTime(2026, 12, 30, 12)).marks, hasLength(1));
  });

  test('before a plan change, leaves only what is still to come', () {
    CatchUp change(DateTime at) => AutoMarker(
      meals: [lunch],
      marks: const [],
      rules: const [],
      now: at,
    ).run(isPlanChanging: true);

    // Lunch is still expected, so it may move to earlier today.
    expect(change(DateTime(2026, 12, 30, 10)).autoFrom, isEmpty);
    // Waiting for its delay.
    expect(change(DateTime(2026, 12, 30, 13, 10)).autoFrom, isEmpty);
    final evening = DateTime(2026, 12, 30, 18);
    expect(change(evening).autoFrom, {'lunch': evening});
  });

  test('catches up a gap of seven days, then moves on', () {
    final result = run(lunch.copyWith(autoFrom: morningOf(7)));

    expect(result.marks, hasLength(8));
    expect(
      result.marks.keys.every((mark) => mark.status == MarkStatus.eaten),
      isTrue,
    );
    expect(result.autoFrom, {'lunch': morningOf(0)});
  });

  test('asks about a longer gap, but marks today', () {
    final result = run(lunch.copyWith(autoFrom: morningOf(8)));

    expect(result.marks.keys.last.date, today);
    expect(result.marks.keys.last.status, MarkStatus.eaten);
    expect(
      result.marks.keys
          .where((mark) => mark.status == MarkStatus.unconfirmed)
          .map((mark) => mark.date),
      [for (var days = 8; days > 0; days--) daysAgo(days)],
    );
  });

  test('skips days off and holidays', () {
    final rule = HolidayRule(
      id: 'away',
      dates: HolidayDates.range(from: daysAgo(3), to: daysAgo(2)),
    );
    final meal = lunch.copyWith(autoFrom: morningOf(4));

    expect(datesOf(run(meal, rules: [rule])), [daysAgo(4), daysAgo(1), today]);
    expect(datesOf(run(meal.withTimes({DateTime.tuesday: 780}))), [daysAgo(1)]);
  });

  test('waits for a delay past midnight before finishing the day', () {
    final dinner = lunch
        .withTimes({for (var day = 1; day <= 7; day++) day: 23 * 60 + 45})
        .copyWith(autoFrom: morningOf(1));

    final before = run(dinner, at: DateTime(2026, 12, 30, 0, 10));
    expect(before.marks, isEmpty);
    expect(before.autoFrom, isEmpty);
    expect(before.nextDue, DateTime(2026, 12, 30, 0, 15));

    final after = run(dinner, at: DateTime(2026, 12, 30, 0, 15));
    expect(datesOf(after), [daysAgo(1)]);
    expect(after.autoFrom, {'lunch': morningOf(0)});
  });

  test('without a time, marks when the day is over', () {
    final fruit = lunch.copyWith(days: Meal.everyDay, autoFrom: morningOf(1));

    expect(datesOf(run(fruit)), [daysAgo(1)]);
  });
}
