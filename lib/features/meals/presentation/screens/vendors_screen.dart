import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/vendor_list.dart';
import 'package:meal_mark/features/meals/presentation/widgets/vendor_tile.dart';

/// Settings for who the user's meals come from.
class VendorsScreen extends ConsumerWidget {
  const VendorsScreen({required this.onOpen, super.key});

  /// Null adds one.
  final ValueChanged<Vendor?> onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(mealEditorProvider);
    final vendors = ref.watch(activeVendorsProvider);

    return AppScaffold(
      title: MealsStrings.providers,
      layout: AppScaffoldLayout.scroll,
      body: AsyncView(
        value: ref.watch(vendorsProvider),
        onRetry: () => ref.invalidate(vendorsProvider),
        builder: (allVendors) {
          final removed = allVendors.where((vendor) => vendor.isArchived);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              if (vendors.isEmpty) const Text(MealsStrings.noProviders),
              VendorList(
                meals: ref.watch(activeMealsProvider),
                vendors: vendors,
                onOpen: onOpen,
              ),
              if (removed.isNotEmpty)
                LabeledField(
                  label: MealsStrings.removedProviders,
                  child: Column(
                    spacing: AppSpacing.sm,
                    children: [
                      for (final vendor in removed)
                        VendorTile(
                          vendor,
                          key: ValueKey(vendor.id),
                          onTap: () => onOpen(vendor),
                        ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
