import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/core/extensions/async_extensions.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/payments/domain/account.dart';
import 'package:meal_mark/features/payments/domain/bill.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';
import 'package:meal_mark/features/payments/domain/ledger.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_di_providers.dart';

/// How each vendor is paid. Those that are not paid through the app are not
/// in it.
final paymentTermsProvider = StreamProvider<List<PaymentTerms>>((ref) {
  final ownerId = ref.watch(ownerIdProvider);
  return ownerId == null
      ? Stream.value(const [])
      : ref.watch(paymentRepositoryProvider).watchTerms(ownerId);
});

/// Newest first.
final vendorEntriesProvider = StreamProvider<List<VendorEntry>>((ref) {
  final ownerId = ref.watch(ownerIdProvider);
  return ownerId == null
      ? Stream.value(const [])
      : ref.watch(paymentRepositoryProvider).watchEntries(ownerId);
});

/// Charges fixed amounts that became due: on opening the app, at midnight and
/// after a change to the terms.
final _fixedChargesProvider = FutureProvider<void>((ref) async {
  final ownerId = ref.watch(ownerIdProvider);
  final today = ref.watch(todayProvider);
  final terms = await ref.watch(paymentTermsProvider.future);
  if (ownerId == null || terms.every((terms) => terms.fixedPaise == null)) {
    return;
  }
  final result = await ref
      .watch(paymentRepositoryProvider)
      .chargeFixed(ownerId, today);
  result.orThrow;
});

/// The marks, prices and payments of each vendor, by vendor ID.
final ledgersProvider = Provider.autoDispose<AsyncValue<Map<String, Ledger>>>((
  ref,
) {
  final terms = ref.watch(paymentTermsProvider);
  final today = ref.watch(todayProvider);
  final countFrom = terms.value?.map((terms) => terms.countFrom).min();
  if (terms.hasValue && countFrom == null) return const AsyncData({});

  final marks = ref.watch(marksProvider((from: countFrom ?? today, to: today)));
  final entries = ref.watch(vendorEntriesProvider);
  return [
    terms,
    ref.watch(_fixedChargesProvider),
    entries,
    marks,
    ref.watch(vendorPricesProvider),
  ].whenAllLoaded(
    () => {
      for (final terms in terms.requireValue)
        terms.vendorId: Ledger(
          terms: terms,
          entries: entries.requireValue,
          marks: marks.requireValue,
          prices: ref.watch(priceListProvider),
          today: today,
        ),
    },
  );
});

/// Where the user stands with each vendor, by vendor ID.
final accountsProvider = Provider.autoDispose<AsyncValue<Map<String, Account>>>(
  (ref) => ref
      .watch(ledgersProvider)
      .whenData(
        (ledgers) => ledgers.mapValues((ledger) => ledger.value.account),
      ),
);

/// The bills of a vendor, newest first.
final billsProvider = Provider.autoDispose
    .family<AsyncValue<List<Bill>>, String?>(
      (ref, vendorId) => ref
          .watch(ledgersProvider)
          .whenData((ledgers) => ledgers[vendorId]?.bills ?? const []),
    );

/// Loads them again after an error.
void reloadAccounts(WidgetRef ref) => ref
  ..invalidate(paymentTermsProvider)
  ..invalidate(vendorEntriesProvider)
  ..invalidate(vendorPricesProvider)
  ..invalidate(holidayRulesProvider)
  ..invalidate(marksProvider);

/// Whether to offer tracking payments, which the survey did not always ask.
final offersPaymentsProvider = Provider<bool>(
  (ref) =>
      !ref.watch(mealSettingsProvider).hasChosenPayments &&
      ref.watch(activeVendorsProvider).isNotEmpty &&
      (ref.watch(paymentTermsProvider).value?.isEmpty ?? false),
);
