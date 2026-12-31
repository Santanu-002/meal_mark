import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/extensions/stream_extensions.dart';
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
          )
          .distinctLists;

  /// Adds [prices] in place of those with an ID in [removed], and of others
  /// that they replace.
  Future<void> savePrices(
    Iterable<VendorPrice> prices, {
    Iterable<String> removed = const [],
  }) => _db.transaction(() async {
    await (_db.delete(
      _db.vendorPrices,
    )..where((row) => row.id.isIn(removed))).go();
    for (final price in prices) {
      await (_db.delete(
        _db.vendorPrices,
      )..where((row) => _isReplaced(row, price))).go();
    }
    for (final price in prices) {
      await _db.into(_db.vendorPrices).insertOnConflictUpdate(_toRow(price));
    }
  });

  /// The same rule as [VendorPrice.replaces].
  Expression<bool> _isReplaced($VendorPricesTable row, VendorPrice price) =>
      row.vendorId.equals(price.vendorId) &
      row.mealId.equalsNullable(price.mealId) &
      row.startsOn.equalsValue(price.startsOn) &
      row.weekday.isNotNull().equals(price.isOnMenu);

  /// Ends everything that [vendorId] charges before [date].
  Future<void> endPricesOf(String vendorId, DateTime date) =>
      _db.transaction(() async {
        final day = Variable(date.isoDate);
        await (_db.delete(_db.vendorPrices)..where(
              (row) =>
                  row.vendorId.equals(vendorId) &
                  row.startsOn.isBiggerOrEqual(day),
            ))
            .go();
        await (_db.update(_db.vendorPrices)..where(
              (row) =>
                  row.vendorId.equals(vendorId) &
                  (row.endsOn.isNull() | row.endsOn.isBiggerOrEqual(day)),
            ))
            .write(VendorPricesCompanion(endsOn: Value(date.plusDays(-1))));
      });

  Future<void> removePricesOf(String vendorId) => (_db.delete(
    _db.vendorPrices,
  )..where((row) => row.vendorId.equals(vendorId))).go();

  static VendorPricesCompanion _toRow(VendorPrice price) => VendorPriceRow(
    id: price.id,
    vendorId: price.vendorId,
    mealId: price.mealId,
    weekday: price.weekday,
    startsOn: price.startsOn,
    endsOn: price.endsOn,
    pricePaise: price.pricePaise,
    dish: price.dish,
    // A row alone would skip the empty values instead of saving them.
  ).toCompanion(false);
}

extension on VendorPriceRow {
  VendorPrice _toEntity() => VendorPrice(
    id: id,
    vendorId: vendorId,
    mealId: mealId,
    weekday: weekday,
    startsOn: startsOn,
    endsOn: endsOn,
    pricePaise: pricePaise,
    dish: dish,
  );
}
