import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/time_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_buttons.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_sheet.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_colors.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_state_label.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';

/// A meal on a date. It can be marked in one tap, or opened for more.
class DayMealTile extends ConsumerWidget {
  const DayMealTile(this.dayMeal, {super.key});

  final DayMeal dayMeal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final DayMeal(:meal, :date, :state, :halfPlates) = dayMeal;
    final vendor = ref.watch(vendorsByIdProvider)[dayMeal.vendorId];
    final isEdited = ref.watch(
      markHistoryProvider(date)
          .select((history) => history.value?[meal.id]?.isEdited ?? false),
    );
    final dish = switch (dayMeal.vendorId) {
      final vendorId? when state != DayMealState.skipped =>
        ref
            .watch(priceListProvider)
            .find(vendorId: vendorId, mealId: meal.id, date: date)
            ?.dish,
      _ => null,
    };
    final details = [
      ?dayMeal.minute?.asTime.format(context),
      ?vendor?.name,
      ?dish,
      if (state != DayMealState.skipped && halfPlates != Meal.onePlate)
        MealsStrings.platesOf(halfPlates),
    ];
    final labels = [
      if (state != DayMealState.upcoming) MealStateLabel(state),
      if (dayMeal.isMarkedByApp) const AppTag(MealsStrings.automatic),
      if (dayMeal.isPlanned) const AppTag(MealsStrings.planned),
      if (isEdited) const AppTag(MealsStrings.edited),
    ];

    return AppCardTile(
      leading: RoundIcon(
        meal.icon.data,
        color: mealColorOf(context, ref, dayMeal),
      ),
      title: meal.name,
      subtitle: details.isEmpty && labels.isEmpty
          ? null
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                if (details.isNotEmpty) Text(details.join(' · ')),
                if (labels.isNotEmpty)
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: labels,
                  ),
              ],
            ),
      trailing: dayMeal.isMarked ? null : MarkButtons(dayMeal),
      onTap: () =>
          showAppSheet(context, MarkSheet(mealId: meal.id, date: date)),
    );
  }
}
