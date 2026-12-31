import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';

/// Shows all meals on home, or only those from one vendor, if there are more. One row above
/// the page, which scrolls sideways up to the edges.
class VendorFilter extends ConsumerWidget {
  const VendorFilter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vendors = ref.watch(activeVendorsProvider);
    if (vendors.length < 2) return const SizedBox.shrink();

    final selected = ref.watch(vendorFilterProvider);
    final filter = ref.read(vendorFilterProvider.notifier);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      child: Row(
        spacing: AppSpacing.sm,
        children: [
          AppChoiceChip(
            label: MealsStrings.allProviders,
            isSelected: selected == null,
            onSelected: (_) => filter.show(null),
          ),
          for (final vendor in vendors)
            AppChoiceChip(
              label: vendor.name,
              isSelected: vendor.id == selected,
              onSelected: (isSelected) =>
                  filter.show(isSelected ? vendor.id : null),
            ),
        ],
      ),
    );
  }
}
