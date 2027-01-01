import 'package:meal_mark/core/database/rows.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/extensions/stream_extensions.dart';
import 'package:meal_mark/core/services/database/payment_db_service.dart';
import 'package:meal_mark/features/meals/data/datasources/mark_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/price_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/entities/terms_change.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';

/// Keeps payments on this device.
class PaymentLocalDataSource {
  const PaymentLocalDataSource(this._payments, this._prices, this._marks);

  final PaymentDbService _payments;
  final PriceLocalDataSource _prices;
  final MarkLocalDataSource _marks;

  Stream<List<PaymentTerms>> watchTerms(String ownerId) =>
      _payments.watchTerms(ownerId).map(_toTerms).distinctLists;

  Stream<List<VendorEntry>> watchEntries(String ownerId) => _payments
      .watchEntries(ownerId)
      .map((rows) => [for (final row in rows) row._toEntity()])
      .distinctLists;

  Future<void> save({
    required List<PaymentTerms> terms,
    required List<VendorPrice> prices,
    required List<VendorEntry> entries,
    List<MealMark> marks = const [],
  }) => _payments.transaction(() async {
    await _marks.saveAutomaticMarks(marks);
    for (final terms in terms) {
      await _saveTerms(terms);
    }
    await _prices.savePrices(prices);
    for (final entry in entries) {
      await _payments.saveEntry(_toRow(entry));
    }
  });

  Future<void> change(TermsChange change) => _payments.transaction(() async {
    final TermsChange(:terms, :prices, :startsOn) = change;
    if (prices != null) {
      await _prices.endPricesOf(terms.vendorId, startsOn!);
    }
    await save(
      terms: [terms],
      prices: prices ?? const [],
      entries: [?change.lastBill],
    );
  });

  Future<void> removeEntry(String entryId) => _payments.removeEntry(entryId);

  Future<void> removeTerms(String vendorId) => _payments.transaction(() async {
    await _payments.removeAll(vendorId);
    await _prices.removePricesOf(vendorId);
  });

  /// Vendors that were removed are no longer charged.
  Future<void> chargeFixed(String ownerId, DateTime today) =>
      _payments.transaction(() async {
        for (final terms in _toTerms(await _payments.getActiveTerms(ownerId))) {
          final bills = terms.billsToCharge(today);
          if (bills.isEmpty) continue;

          for (final bill in bills) {
            await _payments.saveEntry(_toRow(terms.fixedEntryOf(bill)));
          }
          await _saveTerms(
            terms.copyWith(fixedFrom: bills.last.to.plusDays(1)),
          );
        }
      });

  static List<PaymentTerms> _toTerms(List<TermsWithPlans> rows) => [
    for (final (:terms, :pastPlans) in rows)
      terms._toEntity([for (final plan in pastPlans) plan._toEntity()]),
  ];

  /// A form that was open for long must not charge a bill again.
  Future<void> _saveTerms(PaymentTerms terms) async {
    final saved = await _payments.findTerms(terms.vendorId);
    final fixedFrom = saved != null && saved.fixedFrom.isAfter(terms.fixedFrom)
        ? saved.fixedFrom
        : terms.fixedFrom;
    await _payments.saveTerms(
      PaymentTermsRow(
        vendorId: terms.vendorId,
        charging: terms.charging.name,
        fixedPaise: terms.fixedPaise,
        paysInAdvance: terms.paysInAdvance,
        cycle: terms.cycle.name,
        billFrom: terms.billFrom,
        cycleDays: terms.cycleDays,
        countFrom: terms.countFrom,
        fixedFrom: fixedFrom,
      ),
      [
        for (final plan in terms.pastPlans)
          PastBillPlanRow(
            vendorId: terms.vendorId,
            until: plan.until!,
            cycle: plan.cycle.name,
            billFrom: plan.billFrom,
            cycleDays: plan.cycleDays,
          ),
      ],
    );
  }

  static VendorEntryRow _toRow(VendorEntry entry) => VendorEntryRow(
    id: entry.id,
    vendorId: entry.vendorId,
    kind: entry.kind.name,
    amountPaise: entry.amountPaise,
    date: entry.date,
    useFrom: entry.useFrom,
    note: entry.note,
  );
}

extension on PaymentTermsRow {
  PaymentTerms _toEntity(List<BillPlan> pastPlans) => PaymentTerms(
    vendorId: vendorId,
    charging: Charging.values.byName(charging),
    fixedPaise: fixedPaise,
    paysInAdvance: paysInAdvance,
    cycle: BillCycle.values.byName(cycle),
    billFrom: billFrom,
    cycleDays: cycleDays,
    countFrom: countFrom,
    fixedFrom: fixedFrom,
    pastPlans: pastPlans,
  );
}

extension on PastBillPlanRow {
  BillPlan _toEntity() => BillPlan(
    cycle: BillCycle.values.byName(cycle),
    billFrom: billFrom,
    cycleDays: cycleDays,
    until: until,
  );
}

extension on VendorEntryRow {
  VendorEntry _toEntity() => VendorEntry(
    id: id,
    vendorId: vendorId,
    kind: EntryKind.values.byName(kind),
    amountPaise: amountPaise,
    date: date,
    useFrom: useFrom,
    note: note,
  );
}
