import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/time_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/plate_price_field.dart';
import 'package:meal_mark/features/meals/presentation/widgets/plates_dropdown.dart';

/// Changes a meal. Before it is eaten, this changes the plan of that date.
class MarkDetailFields extends ConsumerWidget {
  const MarkDetailFields(this.dayMeal, {required this.usualPrice, super.key});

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
