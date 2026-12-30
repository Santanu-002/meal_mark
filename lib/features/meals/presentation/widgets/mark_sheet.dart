import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_history_list.dart';
import 'package:meal_mark/features/meals/presentation/widgets/plates_dropdown.dart';
import 'package:meal_mark/features/meals/presentation/widgets/reason_picker.dart';

/// Changes the mark of a meal on a date, and shows its history. Every change
/// saves straight away.
class MarkSheet extends ConsumerWidget {
  const MarkSheet({required this.mealId, required this.date, super.key});

  final String mealId;
  final DateTime date;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plan = ref.watch(monthPlanProvider(date.monthAfter(0))).value;
    final dayMeal = plan?.find(mealId, date);
    if (dayMeal == null) return const SizedBox.shrink();

    final history =
        ref.watch(markHistoryProvider((mealId: mealId, date: date))).value ??
        const <MarkChange>[];
    final latest = history.firstOrNull;

    return AppSheet(
      title: dayMeal.meal.name,
      subtitle: MaterialLocalizations.of(context).formatFullDate(date),
      children: [
        _StatusButtons(dayMeal),
        if (dayMeal.state == DayMealState.eaten) ...[
          PlatesDropdown(
            halfPlates: dayMeal.halfPlates,
            onChanged: (halfPlates) => ref
                .read(markProvider.notifier)
                .save(dayMeal.toMark(MarkStatus.eaten, halfPlates: halfPlates)),
          ),
          _VendorDropdown(dayMeal),
        ],
        if (latest != null &&
            (history.length > 1 || latest.mark.status != MarkStatus.eaten))
          ReasonPicker(latest, key: ValueKey(latest.id)),
        if (history.isNotEmpty) MarkHistoryList(history),
      ],
    );
  }
}

class _StatusButtons extends ConsumerWidget {
  const _StatusButtons(this.dayMeal);

  final DayMeal dayMeal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFuture = dayMeal.date.isAfter(ref.watch(todayProvider));
    final selected = switch (dayMeal.state) {
      DayMealState.eaten => MarkStatus.eaten,
      DayMealState.skipped => MarkStatus.skipped,
      _ => MarkStatus.cleared,
    };

    return Wrap(
      spacing: AppSpacing.sm,
      children: [
        for (final status in MarkStatus.values)
          if (status != MarkStatus.eaten || !isFuture)
            ChoiceChip(
              label: Text(MealsStrings.statusOf(status)),
              selected: status == selected,
              onSelected: (_) =>
                  ref.read(markProvider.notifier).save(dayMeal.toMark(status)),
            ),
      ],
    );
  }
}

class _VendorDropdown extends ConsumerWidget {
  const _VendorDropdown(this.dayMeal);

  final DayMeal dayMeal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vendors = [
      for (final vendor in ref.watch(vendorsProvider).value ?? const <Vendor>[])
        if (!vendor.isArchived || vendor.id == dayMeal.vendorId) vendor,
    ];
    if (vendors.isEmpty) return const SizedBox.shrink();

    return AppDropdown<Vendor?>(
      label: MealsStrings.provider,
      value: vendors.firstOrNullWhere((item) => item.id == dayMeal.vendorId),
      options: [null, ...vendors],
      labelOf: (vendor) => vendor?.name ?? MealsStrings.noProvider,
      onChanged: (vendor) => ref
          .read(markProvider.notifier)
          .save(
            dayMeal.toMark(MarkStatus.eaten).copyWith(vendorId: vendor?.id),
          ),
    );
  }
}
