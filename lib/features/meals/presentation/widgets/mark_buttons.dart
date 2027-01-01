import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';

/// Marks a meal as skipped or eaten with one tap.
class MarkButtons extends ConsumerWidget {
  const MarkButtons(this.dayMeal, {super.key});

  final DayMeal dayMeal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFuture = dayMeal.date.isAfter(ref.watch(todayProvider));
    void save(MarkStatus status) =>
        ref.read(markProvider.notifier).save(dayMeal.toMark(status));

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppIconButton(
          label: MealsStrings.skip,
          icon: AppIcons.skipped,
          onPressed: () => save(MarkStatus.skipped),
        ),
        if (!isFuture)
          AppIconButton(
            variant: AppIconButtonVariant.tonal,
            label: MealsStrings.eaten,
            icon: AppIcons.eaten,
            haptic: AppHaptic.success,
            onPressed: () => save(MarkStatus.eaten),
          ),
      ],
    );
  }
}
