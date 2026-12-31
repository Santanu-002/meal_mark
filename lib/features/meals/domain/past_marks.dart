import 'package:dartx/dartx.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';

/// The usual meals from a vendor since [from] and before [today], marked as
/// eaten. Days off are left out, and so is what already has one of [marks].
/// Once a meal is in the app, a blank day can also mean that it was not taken.
List<MealMark> findPastMarks({
  required String vendorId,
  required DateTime from,
  required DateTime today,
  required List<Meal> meals,
  required List<HolidayRule> rules,
  required Iterable<MealMark> marks,
}) {
  final taken = {
    for (final mark in marks)
      if (mark.status != MarkStatus.planned) (mark.mealId, mark.date),
  };
  final addedOn = {for (final meal in meals) meal.id: meal.startsOn};
  final plan = MealPlan(
    // They were eaten before they were added to the app, too.
    meals: [
      for (final meal in meals)
        if (!meal.isArchived)
          meal.copyWith(startsOn: [meal.startsOn, from].min()!),
    ],
    marks: marks,
    rules: [
      for (final rule in rules)
        switch (rule.dates) {
          // It is entered with its next date, but goes on every two weeks.
          AlternateHoliday(from: final next) when next.isAfter(from) =>
            rule.copyWith(
              dates: HolidayDates.alternate(
                from: next.plusDays(
                  -(next.difference(from).inDays / HolidayDates.alternateDays)
                          .ceil() *
                      HolidayDates.alternateDays,
                ),
              ),
            ),
          _ => rule,
        },
    ],
    today: today,
  );
  return [
    for (var date = from; date.isBefore(today); date = date.plusDays(1))
      for (final dayMeal in plan.on(date, vendorId: vendorId))
        if ((dayMeal.state == DayMealState.unmarked ||
                dayMeal.isExpected &&
                    date.isBefore(addedOn[dayMeal.meal.id]!)) &&
            !taken.contains((dayMeal.meal.id, date)))
          dayMeal.toMark(MarkStatus.eaten).copyWith(isAutomatic: true),
  ];
}
