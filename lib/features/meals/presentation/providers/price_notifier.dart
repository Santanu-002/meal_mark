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

  Future<bool> save(VendorPrice price) =>
      run(() => ref.read(priceRepositoryProvider).savePrice(price));

  Future<bool> remove(String priceId) =>
      run(() => ref.read(priceRepositoryProvider).removePrice(priceId));
}
