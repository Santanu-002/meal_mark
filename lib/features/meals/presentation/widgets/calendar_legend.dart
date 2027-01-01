import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_settings.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_dot.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_colors.dart';

/// What each color of [dayMeals] stands for in the calendar.
class CalendarLegend extends ConsumerWidget {
  const CalendarLegend(this.dayMeals, {super.key});

  final Iterable<DayMeal> dayMeals;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showsVendors =
        ref.watch(mealSettingsProvider).colors == CalendarColors.vendor;
    final vendors = ref.watch(vendorsByIdProvider);

    return Wrap(
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.xs,
      children: [
        for (final item in dayMeals.distinctBy(
          (item) => showsVendors ? item.vendorId : item.meal.id,
        ))
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.sm,
            children: [
              MarkDot(
                DayMealState.eaten,
                color:
                    mealColorOf(context, ref, item) ??
                    context.colorScheme.secondary,
              ),
              Flexible(
                child: Text(
                  showsVendors
                      ? vendors[item.vendorId]?.name ?? MealsStrings.noProvider
                      : item.meal.name,
                ),
              ),
            ],
          ),
      ],
    );
  }
}
