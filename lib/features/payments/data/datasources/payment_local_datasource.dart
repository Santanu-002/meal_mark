import 'package:dartx/dartx.dart';
import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/extensions/stream_extensions.dart';
import 'package:meal_mark/features/meals/data/datasources/mark_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/price_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/entities/terms_change.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';

/// Keeps payments on this device.
class PaymentLocalDataSource {
  const PaymentLocalDataSource(this._db);

  final AppDatabase _db;

  Stream<List<PaymentTerms>> watchTerms(String ownerId) =>
      _termsWhere(_db.vendors.ownerId.equals(ownerId))
          .watch()
          .map(_toTerms)
          .distinctLists;

  Stream<List<VendorEntry>> watchEntries(String ownerId) =>
      (_db.select(_db.vendorEntries).join([
              innerJoin(
                _db.vendors,
                _db.vendors.id.equalsExp(_db.vendorEntries.vendorId),
                useColumns: false,
              ),
            ])
            ..where(_db.vendors.ownerId.equals(ownerId))
            ..orderBy([
              OrderingTerm.desc(_db.vendorEntries.date),
              OrderingTerm.desc(_db.vendorEntries.rowId),
            ]))
          .watch()
          .map(
            (rows) => [
              for (final row in rows)
                row.readTable(_db.vendorEntries)._toEntity(),
            ],
          )
          .distinctLists;

  Future<void> save({
    required List<PaymentTerms> terms,
    required List<VendorPrice> prices,
    required List<VendorEntry> entries,
    List<MealMark> marks = const [],
  }) => _db.transaction(() async {
    await MarkLocalDataSource(_db).saveAutomaticMarks(marks);
    for (final terms in terms) {
      await _saveTerms(terms);
    }
    await PriceLocalDataSource(_db).savePrices(prices);
    for (final entry in entries) {
      await _db.into(_db.vendorEntries).insertOnConflictUpdate(_toRow(entry));
    }
  });

  Future<void> change(TermsChange change) => _db.transaction(() async {
    final TermsChange(:terms, :prices, :startsOn) = change;
    if (prices != null) {
      await PriceLocalDataSource(_db).endPricesOf(terms.vendorId, startsOn!);
    }
    await save(
      terms: [terms],
      prices: prices ?? const [],
      entries: [?change.lastBill],
    );
  });

  Future<void> removeEntry(String entryId) => (_db.delete(
    _db.vendorEntries,
  )..where((row) => row.id.equals(entryId))).go();

  Future<void> removeTerms(String vendorId) => _db.transaction(() async {
    await (_db.delete(
      _db.vendorEntries,
    )..where((row) => row.vendorId.equals(vendorId))).go();
    await PriceLocalDataSource(_db).removePricesOf(vendorId);
    await (_db.delete(
      _db.paymentTermsTable,
    )..where((row) => row.vendorId.equals(vendorId))).go();
    await _removePastPlans(vendorId);
  });

  /// Vendors that were removed are no longer charged.
  Future<void> chargeFixed(String ownerId, DateTime today) => _db.transaction(
    () async {
      final rows = await _termsWhere(
        _db.vendors.ownerId.equals(ownerId) &
            _db.vendors.isArchived.equals(false),
      ).get();
      for (final terms in _toTerms(rows)) {
        final bills = terms.billsToCharge(today);
        if (bills.isEmpty) continue;

        for (final bill in bills) {
          await _db
              .into(_db.vendorEntries)
              .insertOnConflictUpdate(_toRow(terms.fixedEntryOf(bill)));
        }
        await _saveTerms(terms.copyWith(fixedFrom: bills.last.to.plusDays(1)));
      }
    },
  );

  JoinedSelectStatement _termsWhere(Expression<bool> condition) =>
      _db.select(_db.paymentTermsTable).join([
          innerJoin(
            _db.vendors,
            _db.vendors.id.equalsExp(_db.paymentTermsTable.vendorId),
            useColumns: false,
          ),
          // One row for each past plan, or a single one if there is none.
          leftOuterJoin(
            _db.pastBillPlans,
            _db.pastBillPlans.vendorId.equalsExp(
              _db.paymentTermsTable.vendorId,
            ),
          ),
        ])
        ..where(condition)
        ..orderBy([OrderingTerm.asc(_db.pastBillPlans.until)]);

  List<PaymentTerms> _toTerms(List<TypedResult> rows) => [
    for (final MapEntry(key: terms, value: rows)
        in rows.groupBy((row) => row.readTable(_db.paymentTermsTable)).entries)
      terms._toEntity([
        for (final row in rows)
          ?row.readTableOrNull(_db.pastBillPlans)?._toEntity(),
      ]),
  ];

  Future<void> _removePastPlans(String vendorId) => (_db.delete(
    _db.pastBillPlans,
  )..where((row) => row.vendorId.equals(vendorId))).go();

  /// A form that was open for long must not charge a bill again.
  Future<void> _saveTerms(PaymentTerms terms) async {
    final saved = await (_db.select(
      _db.paymentTermsTable,
    )..where((row) => row.vendorId.equals(terms.vendorId))).getSingleOrNull();
    final fixedFrom = saved != null && saved.fixedFrom.isAfter(terms.fixedFrom)
        ? saved.fixedFrom
        : terms.fixedFrom;
    await _db
        .into(_db.paymentTermsTable)
        .insertOnConflictUpdate(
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
            // A row alone would skip the empty values instead of saving them.
          ).toCompanion(false),
        );
    await _removePastPlans(terms.vendorId);
    for (final plan in terms.pastPlans) {
      await _db
          .into(_db.pastBillPlans)
          .insert(
            PastBillPlanRow(
              vendorId: terms.vendorId,
              until: plan.until!,
              cycle: plan.cycle.name,
              billFrom: plan.billFrom,
              cycleDays: plan.cycleDays,
            ),
          );
    }
  }

  static VendorEntriesCompanion _toRow(VendorEntry entry) => VendorEntryRow(
    id: entry.id,
    vendorId: entry.vendorId,
    kind: entry.kind.name,
    amountPaise: entry.amountPaise,
    date: entry.date,
    useFrom: entry.useFrom,
    note: entry.note,
  ).toCompanion(false);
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
