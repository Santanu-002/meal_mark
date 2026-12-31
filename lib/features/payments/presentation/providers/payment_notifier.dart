import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/common/mixins/action_runner.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';
import 'package:meal_mark/features/payments/domain/payment_start.dart';
import 'package:meal_mark/features/payments/domain/repositories/payment_repository.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_di_providers.dart';

final paymentProvider = AsyncNotifierProvider<PaymentNotifier, void>(
  PaymentNotifier.new,
);

/// Changes how vendors are paid, and what was paid.
class PaymentNotifier extends AsyncNotifier<void> with ActionRunner {
  PaymentRepository get _repository => ref.read(paymentRepositoryProvider);

  @override
  FutureOr<void> build() {}

  /// Starts tracking the payments of vendors that had none.
  Future<bool> start(List<PaymentStart> starts) => run(
    () => _repository.save(
      terms: [for (final start in starts) start.terms],
      prices: [for (final start in starts) ...start.prices],
      entries: [for (final start in starts) ...start.entries],
      marks: [for (final start in starts) ...start.pastMarks],
    ),
  );

  /// Earlier meals keep their prices.
  Future<bool> change(PaymentTerms terms, PaymentSetup setup) {
    final prices = ref.read(vendorPricesProvider).value ?? const [];
    final change = setup.changing(
      terms,
      ref.read(todayProvider),
      pricedMealIds: _mealsOf(terms, prices),
    );
    return run(() => _repository.change(change));
  }

  static Iterable<String> _mealsOf(
    PaymentTerms terms,
    List<VendorPrice> prices,
  ) => [
    for (final price in prices)
      if (price.vendorId == terms.vendorId) ?price.mealId,
  ];

  Future<bool> stop(String vendorId) =>
      run(() => _repository.removeTerms(vendorId));

  Future<bool> saveEntries(List<VendorEntry> entries) =>
      run(() => _repository.save(entries: entries));

  Future<bool> removeEntry(String entryId) =>
      run(() => _repository.removeEntry(entryId));
}
