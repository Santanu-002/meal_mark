import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';

/// A plan with each of [meals] eaten on all its days in [range], to show what
/// the calendar can look like.
MealPlan examplePlanOf(
  List<Meal> meals, {
  required DateRange range,
  required DateTime today,
}) {
  final started = [
    for (final meal in meals) meal.copyWith(startsOn: range.from),
  ];
  final usual = MealPlan(meals: started, marks: const [], today: today);
  return MealPlan(
    meals: started,
    today: today,
    marks: [
      for (final date in range.dates)
        for (final item in usual.on(date))
          if (item.isExpected) item.toMark(MarkStatus.eaten),
    ],
  );
}
