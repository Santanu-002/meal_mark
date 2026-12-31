import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/vendor_form.dart';

/// Adds a vendor, or edits the one with [vendorId].
class VendorScreen extends ConsumerWidget {
  const VendorScreen({this.vendorId, super.key});

  final String? vendorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editor = ref.read(mealEditorProvider.notifier);

    return AsyncView(
      value: ref.watch(vendorsProvider),
      onRetry: () => ref.invalidate(vendorsProvider),
      loading: const AppScaffold(body: ListSkeleton()),
      builder: (_) {
        final vendors = ref.watch(activeVendorsProvider);
        return VendorForm(
          vendor: vendors.firstOrNullWhere((vendor) => vendor.id == vendorId),
          meals: ref.watch(activeMealsProvider),
          others: vendors.where((vendor) => vendor.id != vendorId),
          onSaved: editor.saveVendor,
          onRemoved: (vendor) => editor.archiveVendor(vendor.id),
        );
      },
    );
  }
}
