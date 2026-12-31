import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/time_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/plate_price_field.dart';
import 'package:meal_mark/features/meals/presentation/widgets/plates_dropdown.dart';

/// The details of a meal. Before it is eaten, a change to them is a plan for
/// that date.
class MarkDetailFields extends StatelessWidget {
  const MarkDetailFields(
    this.mark, {
    required this.usualPrice,
    required this.onChanged,
    super.key,
  });

  final MealMark mark;

  /// Null if there is none, and zero if the vendor gets a fixed amount.
  final int? usualPrice;
  final ValueChanged<MealMark> onChanged;

  @override
  Widget build(BuildContext context) {
    final isEaten = this.mark.status == MarkStatus.eaten;
    final mark = isEaten
        ? this.mark
        : this.mark.copyWith(status: MarkStatus.planned);
    final plates = PlatesDropdown(
      halfPlates: mark.halfPlates,
      onChanged: (halfPlates) =>
          onChanged(mark.copyWith(halfPlates: halfPlates)),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        if (!isEaten)
          AppTimeField(
            label: MealsStrings.time,
            value: mark.minute?.asTime,
            onChanged: (time) =>
                onChanged(mark.copyWith(minute: time.minuteOfDay)),
          ),
        _VendorDropdown(
          vendorId: mark.vendorId,
          // The other vendor has their own price.
          onChanged: (vendorId) =>
              onChanged(mark.copyWith(vendorId: vendorId, pricePaise: null)),
        ),
        if ((mark.pricePaise ?? usualPrice, usualPrice) case (
          final price?,
          != 0,
        ))
          SideBySide(
            first: plates,
            second: PlatePriceField(
              paise: price,
              onChanged: (paise) => onChanged(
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
