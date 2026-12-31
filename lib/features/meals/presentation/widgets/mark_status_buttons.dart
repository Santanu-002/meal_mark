import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';

/// Picks whether a meal was eaten, skipped or neither.
class MarkStatusButtons extends ConsumerWidget {
  const MarkStatusButtons(
    this.dayMeal, {
    required this.selected,
    required this.onChanged,
    super.key,
  });

  /// The meal as it is saved.
  final DayMeal dayMeal;
  final MarkStatus selected;
  final ValueChanged<MarkStatus> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(todayProvider);
    final isPast = dayMeal.date.isBefore(today);
    final isFuture = dayMeal.date.isAfter(today);
    final canPlan =
        !isPast &&
        (dayMeal.isPlanned ||
            dayMeal.state == DayMealState.off ||
            selected == MarkStatus.planned);

    return Wrap(
      spacing: AppSpacing.sm,
      children: [
        for (final status in [
          if (canPlan) MarkStatus.planned,
          if (!isFuture) MarkStatus.eaten,
          MarkStatus.skipped,
          MarkStatus.cleared,
        ])
          AppChoiceChip(
            label: status == MarkStatus.cleared && (canPlan || isFuture)
                ? MealsStrings.asUsual
                : MealsStrings.statusOf(status),
            isSelected: status == selected,
            onSelected: (isSelected) {
              if (isSelected) onChanged(status);
            },
          ),
      ],
    );
  }
}
