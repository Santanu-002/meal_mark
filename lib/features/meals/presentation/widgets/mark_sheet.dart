import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/extensions/time_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_history_list.dart';
import 'package:meal_mark/features/meals/presentation/widgets/plate_price_field.dart';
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
    final plan = ref.watch(mealPlanProvider(date.wholeMonth)).value;
    final dayMeal = plan?.find(mealId, date);
    if (dayMeal == null) return const SizedBox.shrink();

    final history =
        ref.watch(markHistoryProvider((mealId: mealId, date: date))).value ??
        const <MarkChange>[];
    final latest = history.firstOrNull;
    final usualPrice = switch (dayMeal.vendorId) {
      final vendorId? =>
        ref
            .watch(priceListProvider)
            .find(vendorId: vendorId, mealId: mealId, date: date)
            ?.pricePaise,
      null => null,
    };

    return AppSheet(
      title: dayMeal.meal.name,
      subtitle: MaterialLocalizations.of(context).formatFullDate(date),
      hasSidePadding: false,
      children: [
        SidePadding(child: _StatusButtons(dayMeal)),
        if (dayMeal.state == DayMealState.eaten ||
            dayMeal.state == DayMealState.upcoming)
          SidePadding(child: _DetailFields(dayMeal, usualPrice: usualPrice)),
        // Without a price, or with a fixed amount, it would change nothing.
        if (dayMeal.state == DayMealState.skipped && (usualPrice ?? 0) > 0)
          AppSwitchField(
            label: MealsStrings.stillCharged,
            help: MealsStrings.stillChargedHelp,
            value: dayMeal.isCharged,
            onChanged: (isCharged) => ref
                .read(markProvider.notifier)
                .save(
                  dayMeal
                      .toMark(MarkStatus.skipped)
                      .copyWith(isCharged: isCharged),
                ),
          ),
        if (latest != null &&
            latest.mark.status != MarkStatus.planned &&
            (history.isEdited || latest.mark.status != MarkStatus.eaten))
          SidePadding(child: ReasonPicker(latest, key: ValueKey(latest.id))),
        if (history.isNotEmpty) SidePadding(child: MarkHistoryList(history)),
      ],
    );
  }
}

/// Changes a meal. Before it is eaten, this changes the plan of that date.
class _DetailFields extends ConsumerWidget {
  const _DetailFields(this.dayMeal, {required this.usualPrice});

  final DayMeal dayMeal;

  /// Null if there is none, and zero if the vendor gets a fixed amount.
  final int? usualPrice;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isUpcoming = dayMeal.state == DayMealState.upcoming;
    final mark = dayMeal.toMark(
      isUpcoming ? MarkStatus.planned : MarkStatus.eaten,
    );
    final save = ref.read(markProvider.notifier).save;
    final plates = PlatesDropdown(
      halfPlates: dayMeal.halfPlates,
      onChanged: (halfPlates) => save(mark.copyWith(halfPlates: halfPlates)),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        if (isUpcoming)
          AppTimeField(
            label: MealsStrings.time,
            value: dayMeal.minute?.asTime,
            onChanged: (time) => save(mark.copyWith(minute: time.minuteOfDay)),
          ),
        _VendorDropdown(
          vendorId: dayMeal.vendorId,
          // The other vendor has their own price.
          onChanged: (vendorId) =>
              save(mark.copyWith(vendorId: vendorId, pricePaise: null)),
        ),
        if ((dayMeal.pricePaise ?? usualPrice, usualPrice) case (
          final price?,
          != 0,
        ))
          SideBySide(
            first: plates,
            second: PlatePriceField(
              paise: price,
              onChanged: (paise) => save(
                mark.copyWith(pricePaise: paise == usualPrice ? null : paise),
              ),
            ),
          )
        else
          plates,
      ],
    );
  }
}

class _StatusButtons extends ConsumerWidget {
  const _StatusButtons(this.dayMeal);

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

class _VendorDropdown extends ConsumerWidget {
  const _VendorDropdown({required this.vendorId, required this.onChanged});

  final String? vendorId;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vendors = [
      for (final vendor in ref.watch(vendorsProvider).value ?? const <Vendor>[])
        if (!vendor.isArchived || vendor.id == vendorId) vendor,
    ];
    if (vendors.isEmpty) return const SizedBox.shrink();

    return AppDropdown<Vendor?>(
      label: MealsStrings.provider,
      value: vendors.firstOrNullWhere((vendor) => vendor.id == vendorId),
      options: [null, ...vendors],
      labelOf: (vendor) => vendor?.name ?? MealsStrings.noProvider,
      onChanged: (vendor) => onChanged(vendor?.id),
    );
  }
}
