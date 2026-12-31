import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';

/// Picks which meal a price is for, or all of them.
class PricedMealDropdown extends StatelessWidget {
  const PricedMealDropdown({
    required this.meals,
    required this.mealId,
    required this.onChanged,
    super.key,
  });

  /// Including those that were removed, which may still have a price.
  final List<Meal> meals;

  /// Null for all meals.
  final String? mealId;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final options = [
      for (final meal in meals)
        if (!meal.isArchived || meal.id == mealId) meal,
    ];
    return AppDropdown<Meal?>(
      label: PaymentsStrings.pricedMeal,
      value: options.firstOrNullWhere((meal) => meal.id == mealId),
      options: [null, ...options],
      labelOf: (meal) => meal?.name ?? PaymentsStrings.allMeals,
      onChanged: (meal) => onChanged(meal?.id),
    );
  }
}
