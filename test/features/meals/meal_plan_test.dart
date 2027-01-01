import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';

void main() {
  // A Wednesday.
  final today = DateTime.utc(2026, 12, 30);
  final yesterday = DateTime.utc(2026, 12, 29);
  final lunch = Meal(
    id: 'lunch',
    name: 'Lunch',
    icon: MealIcon.lunch,
    startsOn: DateTime.utc(2026, 12),
  ).withVendor('a');

  DayMeal resolve(
    Meal meal,
    DateTime date, [
    List<MealMark> marks = const [],
  ]) => MealPlan(meals: [meal], marks: marks, today: today).on(date).single;

  MealMark mark(MarkStatus status, {DateTime? date}) => MealMark(
    mealId: 'lunch',
    date: date ?? yesterday,
    status: status,
    halfPlates: 3,
    vendorId: 'b',
  );

  test('an unmarked meal depends on the date', () {
    expect(resolve(lunch, yesterday).state, DayMealState.notTaken);
    expect(resolve(lunch, today).state, DayMealState.upcoming);
    expect(
      resolve(lunch, DateTime.utc(2026, 11, 30)).state,
      DayMealState.notStarted,
    );
  });

  test('a blank day can ask to be marked', () {
    final meal = lunch.copyWith(isBlankNotTaken: false);

    expect(resolve(meal, yesterday).state, DayMealState.unmarked);
    expect(resolve(meal, today).state, DayMealState.upcoming);
  });

  test('uses the plan of the weekday', () {
    final days = [...lunch.days];
    days[DateTime.tuesday - 1] = const MealDay(vendorId: 'b');
    days[DateTime.sunday - 1] = const MealDay(isOff: true);
    final meal = lunch.copyWith(days: days);

    expect(resolve(meal, yesterday).vendorId, 'b');
    expect(resolve(meal, today).vendorId, 'a');
    expect(resolve(meal, DateTime.utc(2027, 1, 3)).state, DayMealState.off);
    expect(meal.usualVendorId, 'a');
  });

  test('a day is off if every meal is, and none was eaten', () {
    final off = lunch.copyWith(
      days: List.filled(DateTime.daysPerWeek, const MealDay(isOff: true)),
    );
    final dinner = lunch.copyWith(id: 'dinner');
    final later = dinner.copyWith(startsOn: today);
    bool isDayOff(List<Meal> meals, [List<MealMark> marks = const []]) =>
        MealPlan(
          meals: meals,
          marks: marks,
          today: today,
        ).on(yesterday).isDayOff;

    expect(isDayOff([off]), isTrue);
    expect(isDayOff([off, later]), isTrue);
    expect(isDayOff([off, dinner]), isFalse);
    expect(isDayOff([later]), isFalse);
    expect(isDayOff([off], [mark(MarkStatus.eaten)]), isFalse);
  });

  test('a mark keeps its own vendor and plates, even on a day off', () {
    final meal = lunch.copyWith(
      days: List.filled(7, const MealDay(isOff: true)),
    );
    final result = resolve(meal, yesterday, [mark(MarkStatus.eaten)]);

    expect(result.state, DayMealState.eaten);
    expect(result.vendorId, 'b');
    expect(result.halfPlates, 3);
  });

  test('a cleared mark goes back to the plan', () {
    final result = resolve(lunch, yesterday, [mark(MarkStatus.cleared)]);

    expect(result.state, DayMealState.notTaken);
    expect(result.vendorId, 'a');
  });

  test('an archived meal shows only where it was marked', () {
    final plan = MealPlan(
      meals: [lunch.copyWith(isArchived: true)],
      marks: [mark(MarkStatus.skipped)],
      today: today,
    );

    expect(plan.on(yesterday).single.state, DayMealState.skipped);
    expect(plan.on(today), isEmpty);
    expect(plan.find('lunch', today)?.state, DayMealState.upcoming);
  });
}
