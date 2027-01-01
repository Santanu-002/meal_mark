import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/example_plan.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';

void main() {
  test('every meal is eaten on its days, also before it was added', () {
    final today = DateTime.utc(2026, 7, 15);
    final meal = Meal(
      id: 'lunch',
      name: 'Lunch',
      icon: MealIcon.lunch,
      startsOn: today,
    );
    final week = today.wholeWeek(DateTime.monday);
    final plan = examplePlanOf(
      [
        // Not on Sundays.
        meal.copyWith(
          days: [...meal.days.take(6), meal.days.last.copyWith(isOff: true)],
        ),
      ],
      range: week,
      today: today,
    );

    expect(
      [for (final date in week.dates) plan.on(date).single.state],
      [...List.filled(6, DayMealState.eaten), DayMealState.off],
    );
  });
}
