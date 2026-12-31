import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/common/mixins/action_runner.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';

final priceProvider = AsyncNotifierProvider<PriceNotifier, void>(
  PriceNotifier.new,
);

/// Changes what a plate costs.
class PriceNotifier extends AsyncNotifier<void> with ActionRunner {
  @override
  FutureOr<void> build() {}

  /// Adds [prices], such as a menu, in place of [removed].
  Future<bool> save(
    List<VendorPrice> prices, {
    List<VendorPrice> removed = const [],
  }) => run(
    () =>
        ref.read(priceRepositoryProvider).savePrices(prices, removed: removed),
  );

  Future<bool> remove(List<VendorPrice> prices) =>
      save(const [], removed: prices);
}
