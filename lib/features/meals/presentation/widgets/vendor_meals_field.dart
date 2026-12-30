import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/domain/entities/week_times.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_schedule_field.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';

/// Chooses which meals a vendor provides, and the days and times of each.
class VendorMealsField extends StatelessWidget {
  const VendorMealsField({
    required this.meals,
    required this.others,
    required this.times,
    required this.onChanged,
    super.key,
  });

  final List<Meal> meals;

  /// The user's other vendors.
  final Iterable<Vendor> others;

  /// Of each chosen meal, by its ID.
  final Map<String, WeekTimes> times;
  final ValueChanged<Map<String, WeekTimes>> onChanged;

  void _choose(Meal meal, {required bool isChosen}) => onChanged(
    isChosen
        ? {...times, meal.id: meal.openTimes}
        : ({...times}..remove(meal.id)),
  );

  Map<int, Vendor> _takenBy(Meal meal) => {
    for (final vendor in others)
      for (final weekday in meal.timesFrom(vendor.id).keys) weekday: vendor,
  };

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.sm,
    children: [
      LabeledField(
        label: MealsStrings.providedMeals,
        child: Wrap(
          spacing: AppSpacing.sm,
          children: [
            for (final meal in meals)
              AppChoiceChip(
                label: meal.name,
                isSelected: times.containsKey(meal.id),
                onSelected: (isChosen) => _choose(meal, isChosen: isChosen),
              ),
          ],
        ),
      ),
      for (final meal in meals)
        if (times[meal.id] case final mealTimes?)
          Card(
            key: ValueKey(meal.id),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: MealScheduleField(
                label: meal.name,
                icon: meal.icon.data,
                times: mealTimes,
                takenBy: _takenBy(meal),
                onChanged: (mealTimes) =>
                    onChanged({...times, meal.id: mealTimes}),
              ),
            ),
          ),
    ],
  );
}
