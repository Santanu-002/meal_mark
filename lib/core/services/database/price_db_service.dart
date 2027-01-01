import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/services/database/db_service.dart';

class PriceDbService extends DbService {
  const PriceDbService(super.db);

  /// Latest start first.
  Stream<List<VendorPriceRow>> watch(String ownerId) =>
      (db.select(db.vendorPrices).join([
              innerJoin(
                db.vendors,
                db.vendors.id.equalsExp(db.vendorPrices.vendorId),
                useColumns: false,
              ),
            ])
            ..where(db.vendors.ownerId.equals(ownerId))
            ..orderBy([OrderingTerm.desc(db.vendorPrices.startsOn)]))
          .watch()
          .map(
            (rows) => [for (final row in rows) row.readTable(db.vendorPrices)],
          );

  /// Adds [prices] in place of those with an ID in [removed], and of others
  /// that they replace.
  Future<void> save(
    Iterable<VendorPriceRow> prices, {
    Iterable<String> removed = const [],
  }) => db.transaction(() async {
    await _removeWhere((row) => row.id.isIn(removed));
    for (final price in prices) {
      await _removeWhere((row) => _isReplaced(row, price));
    }
    for (final price in prices) {
      await db
          .into(db.vendorPrices)
          // A row alone would skip the empty values instead of saving them.
          .insertOnConflictUpdate(price.toCompanion(false));
    }
  });

  /// The same rule as `VendorPrice.replaces`.
  Expression<bool> _isReplaced($VendorPricesTable row, VendorPriceRow price) =>
      row.vendorId.equals(price.vendorId) &
      row.mealId.equalsNullable(price.mealId) &
      row.startsOn.equalsValue(price.startsOn) &
      row.weekday.isNotNull().equals(price.weekday != null);

  /// Ends everything that [vendorId] charges before [date].
  Future<void> endAll(String vendorId, DateTime date) =>
      db.transaction(() async {
        final day = Variable(date.isoDate);
        await _removeWhere(
          (row) =>
              row.vendorId.equals(vendorId) & row.startsOn.isBiggerOrEqual(day),
        );
        await (db.update(db.vendorPrices)..where(
              (row) =>
                  row.vendorId.equals(vendorId) &
                  (row.endsOn.isNull() | row.endsOn.isBiggerOrEqual(day)),
            ))
            .write(VendorPricesCompanion(endsOn: Value(date.plusDays(-1))));
      });

  Future<void> removeAll(String vendorId) =>
      _removeWhere((row) => row.vendorId.equals(vendorId));

  Future<void> _removeWhere(
    Expression<bool> Function($VendorPricesTable row) condition,
  ) => (db.delete(db.vendorPrices)..where(condition)).go();
}
