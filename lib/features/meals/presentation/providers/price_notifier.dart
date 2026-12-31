import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/common/mixins/action_runner.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/meals/domain/price_list.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';

/// The prices of all the user's vendors, latest first.
final vendorPricesProvider = StreamProvider<List<VendorPrice>>((ref) {
  final ownerId = ref.watch(ownerIdProvider);
  return ownerId == null
      ? Stream.value(const [])
      : ref.watch(priceRepositoryProvider).watchPrices(ownerId);
});

final priceListProvider = Provider<PriceList>(
  (ref) => PriceList(ref.watch(vendorPricesProvider).value ?? const []),
);

final priceProvider = AsyncNotifierProvider<PriceNotifier, void>(
  PriceNotifier.new,
);

/// Changes what a plate costs.
class PriceNotifier extends AsyncNotifier<void> with ActionRunner {
  @override
  FutureOr<void> build() {}

  Future<bool> save(VendorPrice price) =>
      run(() => ref.read(priceRepositoryProvider).savePrice(price));

  Future<bool> remove(String priceId) =>
      run(() => ref.read(priceRepositoryProvider).removePrice(priceId));
}
