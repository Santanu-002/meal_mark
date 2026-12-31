import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/day_meal_tile.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_plan_view.dart';

/// Every meal on [date], ready to mark.
class DayMeals extends ConsumerWidget {
  const DayMeals({required this.date, this.vendorId, super.key});

  final DateTime date;

  /// Only meals from this vendor, unless null.
  final String? vendorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(markProvider);

    return MealPlanView(
      range: date.wholeMonth,
      builder: (plan) {
        final dayMeals = plan.on(date, vendorId: vendorId);
        if (dayMeals.isEmpty) {
          return Text(
            vendorId == null
                ? MealsStrings.noMealsOnDay
                : MealsStrings.noProviderMealsOnDay,
          );
        }
        return Column(
          spacing: AppSpacing.sm,
          children: [
            for (final dayMeal in dayMeals)
              DayMealTile(dayMeal, key: ValueKey(dayMeal.meal.id)),
          ],
        );
      },
    );
  }
}
