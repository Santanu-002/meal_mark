import 'package:dartx/dartx.dart';
import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/services/database/db_service.dart';

/// How a vendor is paid, with the plans before it, oldest first.
typedef TermsWithPlans = ({
  PaymentTermsRow terms,
  List<PastBillPlanRow> pastPlans,
});

/// How vendors are paid, and the entries of their accounts.
class PaymentDbService extends DbService {
  const PaymentDbService(super.db);

  Stream<List<TermsWithPlans>> watchTerms(String ownerId) =>
      _termsWhere(db.vendors.ownerId.equals(ownerId)).watch().map(_group);

  /// Without the vendors that are archived.
  Future<List<TermsWithPlans>> getActiveTerms(String ownerId) async => _group(
    await _termsWhere(
      db.vendors.ownerId.equals(ownerId) & db.vendors.isArchived.equals(false),
    ).get(),
  );

  JoinedSelectStatement _termsWhere(Expression<bool> condition) =>
      db.select(db.paymentTermsTable).join([
          innerJoin(
            db.vendors,
            db.vendors.id.equalsExp(db.paymentTermsTable.vendorId),
            useColumns: false,
          ),
          // One row for each past plan, or a single one if there is none.
          leftOuterJoin(
            db.pastBillPlans,
            db.pastBillPlans.vendorId.equalsExp(db.paymentTermsTable.vendorId),
          ),
        ])
        ..where(condition)
        ..orderBy([OrderingTerm.asc(db.pastBillPlans.until)]);

  List<TermsWithPlans> _group(List<TypedResult> rows) => [
    for (final MapEntry(key: terms, value: rows)
        in rows.groupBy((row) => row.readTable(db.paymentTermsTable)).entries)
      (
        terms: terms,
        pastPlans: [
          for (final row in rows) ?row.readTableOrNull(db.pastBillPlans),
        ],
      ),
  ];

  Future<PaymentTermsRow?> findTerms(String vendorId) => (db.select(
    db.paymentTermsTable,
  )..where((row) => row.vendorId.equals(vendorId))).getSingleOrNull();

  Future<void> saveTerms(
    PaymentTermsRow terms,
    List<PastBillPlanRow> pastPlans,
  ) => db.transaction(() async {
    await db
        .into(db.paymentTermsTable)
        // A row alone would skip the empty values instead of saving them.
        .insertOnConflictUpdate(terms.toCompanion(false));
    await _removePastPlans(terms.vendorId);
    for (final plan in pastPlans) {
      await db.into(db.pastBillPlans).insert(plan);
    }
  });

  Future<void> _removePastPlans(String vendorId) => (db.delete(
    db.pastBillPlans,
  )..where((row) => row.vendorId.equals(vendorId))).go();

  /// Latest first.
  Stream<List<VendorEntryRow>> watchEntries(String ownerId) =>
      (db.select(db.vendorEntries).join([
              innerJoin(
                db.vendors,
                db.vendors.id.equalsExp(db.vendorEntries.vendorId),
                useColumns: false,
              ),
            ])
            ..where(db.vendors.ownerId.equals(ownerId))
            ..orderBy([
              OrderingTerm.desc(db.vendorEntries.date),
              OrderingTerm.desc(db.vendorEntries.rowId),
            ]))
          .watch()
          .map(
            (rows) => [for (final row in rows) row.readTable(db.vendorEntries)],
          );

  Future<void> saveEntry(VendorEntryRow entry) => db
      .into(db.vendorEntries)
      .insertOnConflictUpdate(entry.toCompanion(false));

  Future<void> removeEntry(String entryId) => (db.delete(
    db.vendorEntries,
  )..where((row) => row.id.equals(entryId))).go();

  /// Removes the entries of [vendorId] and how they are paid.
  Future<void> removeAll(String vendorId) => db.transaction(() async {
    await (db.delete(
      db.vendorEntries,
    )..where((row) => row.vendorId.equals(vendorId))).go();
    await (db.delete(
      db.paymentTermsTable,
    )..where((row) => row.vendorId.equals(vendorId))).go();
    await _removePastPlans(vendorId);
  });
}
