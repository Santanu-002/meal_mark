import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_sheet.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';
import 'package:meal_mark/features/meals/presentation/widgets/round_icon.dart';

/// A meal on a date. It can be marked in one tap, or opened for more.
class DayMealTile extends ConsumerWidget {
  const DayMealTile(this.dayMeal, {super.key});

  final DayMeal dayMeal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final DayMeal(:meal, :date, :state, :halfPlates) = dayMeal;
    final vendor = ref.watch(vendorsByIdProvider)[dayMeal.vendorId];
    final history = ref
        .watch(markHistoryProvider((mealId: meal.id, date: date)))
        .value;
    final details = [
      if (state != DayMealState.upcoming) MealsStrings.stateOf(state),
      ?vendor?.name,
      if (state != DayMealState.skipped && halfPlates != Meal.onePlate)
        MealsStrings.platesOf(halfPlates),
      if (history != null && history.length > 1) MealsStrings.edited,
    ];

    return Card(
      child: ListTile(
        leading: RoundIcon(meal.icon.data, color: vendor?.color),
        title: Text(meal.name),
        subtitle: details.isEmpty ? null : Text(details.join(' · ')),
        trailing: dayMeal.isMarked ? _StateIcon(state) : _MarkButtons(dayMeal),
        onTap: () =>
            showAppSheet(context, MarkSheet(mealId: meal.id, date: date)),
      ),
    );
  }
}

class _StateIcon extends StatelessWidget {
  const _StateIcon(this.state);

  final DayMealState state;

  @override
  Widget build(BuildContext context) => state == DayMealState.eaten
      ? Icon(Icons.check_circle_rounded, color: context.colorScheme.secondary)
      : const Icon(Icons.remove_circle_outline_rounded);
}

class _MarkButtons extends ConsumerWidget {
  const _MarkButtons(this.dayMeal);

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
          icon: Icons.remove_rounded,
          onPressed: () => save(MarkStatus.skipped),
        ),
        if (!isFuture)
          AppIconButton(
            variant: AppIconButtonVariant.tonal,
            label: MealsStrings.eaten,
            icon: Icons.check_rounded,
            onPressed: () => save(MarkStatus.eaten),
          ),
      ],
    );
  }
}
