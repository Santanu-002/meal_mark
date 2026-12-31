import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/meals/presentation/providers/meals_provider.dart';

/// The ID of the only vendor whose meals show on home, or null for all.
final vendorFilterProvider = NotifierProvider<VendorFilterNotifier, String?>(
  VendorFilterNotifier.new,
);

class VendorFilterNotifier extends Notifier<String?> {
  @override
  String? build() {
    // A vendor that is removed would leave nothing to show.
    final vendors = ref.watch(activeVendorsProvider);
    final chosen = stateOrNull;
    return vendors.any((vendor) => vendor.id == chosen) ? chosen : null;
  }

  void show(String? vendorId) => state = vendorId;
}
