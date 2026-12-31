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
  const MarkStatusButtons(this.dayMeal, {super.key});

  final DayMeal dayMeal;

  MarkStatus get _selected => switch (dayMeal.state) {
    DayMealState.eaten => MarkStatus.eaten,
    DayMealState.skipped => MarkStatus.skipped,
    _ when dayMeal.isPlanned => MarkStatus.planned,
    _ => MarkStatus.cleared,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(todayProvider);
    final isPast = dayMeal.date.isBefore(today);
    final isFuture = dayMeal.date.isAfter(today);
    final canPlan =
        !isPast && (dayMeal.isPlanned || dayMeal.state == DayMealState.off);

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
            isSelected: status == _selected,
            onSelected: (isSelected) {
              if (!isSelected) return;
              ref.read(markProvider.notifier).save(dayMeal.toMark(status));
            },
          ),
      ],
    );
  }
}
