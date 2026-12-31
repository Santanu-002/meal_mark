import 'package:dartx/dartx.dart';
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
    ref.listen(activeVendorsProvider, (_, vendors) {
      if (vendors.none((vendor) => vendor.id == state)) state = null;
    });
    return null;
  }

  void show(String? vendorId) => state = vendorId;
}
