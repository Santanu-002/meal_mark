import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';

/// Keeps what vendors ask for a plate on this device.
class PriceLocalDataSource {
  const PriceLocalDataSource(this._db);

  final AppDatabase _db;

  Stream<List<VendorPrice>> watchPrices(String ownerId) =>
      (_db.select(_db.vendorPrices).join([
              innerJoin(
                _db.vendors,
                _db.vendors.id.equalsExp(_db.vendorPrices.vendorId),
                useColumns: false,
              ),
            ])
            ..where(_db.vendors.ownerId.equals(ownerId))
            ..orderBy([OrderingTerm.desc(_db.vendorPrices.startsOn)]))
          .watch()
          .map(
            (rows) => [
              for (final row in rows)
                row.readTable(_db.vendorPrices)._toEntity(),
            ],
          );

  /// Takes the place of another price for the same meals and date.
  Future<void> savePrice(VendorPrice price) => _db.transaction(() async {
    await (_db.delete(_db.vendorPrices)..where(
          (row) =>
              row.vendorId.equals(price.vendorId) &
              row.mealId.equalsNullable(price.mealId) &
              row.startsOn.equalsValue(price.startsOn),
        ))
        .go();
    await _db
        .into(_db.vendorPrices)
        .insertOnConflictUpdate(
          VendorPriceRow(
            id: price.id,
            vendorId: price.vendorId,
            mealId: price.mealId,
            startsOn: price.startsOn,
            pricePaise: price.pricePaise,
            // A row alone would skip the empty values instead of saving them.
          ).toCompanion(false),
        );
  });

  /// Removes what [vendorId] charges from a date on, or all of it.
  Future<void> removePricesOf(String vendorId, {DateTime? from}) =>
      (_db.delete(_db.vendorPrices)..where((row) {
            final isTheirs = row.vendorId.equals(vendorId);
            return from == null
                ? isTheirs
                : isTheirs &
                      row.startsOn.isBiggerOrEqual(Variable(from.isoDate));
          }))
          .go();

  Future<void> removePrice(String priceId) => (_db.delete(
    _db.vendorPrices,
  )..where((row) => row.id.equals(priceId))).go();
}

extension on VendorPriceRow {
  VendorPrice _toEntity() => VendorPrice(
    id: id,
    vendorId: vendorId,
    mealId: mealId,
    startsOn: startsOn,
    pricePaise: pricePaise,
  );
}
