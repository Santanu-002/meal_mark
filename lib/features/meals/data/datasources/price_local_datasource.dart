import 'package:meal_mark/core/database/rows.dart';
import 'package:meal_mark/core/extensions/stream_extensions.dart';
import 'package:meal_mark/core/services/database/price_db_service.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';

/// Keeps what vendors ask for a plate on this device.
class PriceLocalDataSource {
  const PriceLocalDataSource(this._prices);

  final PriceDbService _prices;

  Stream<List<VendorPrice>> watchPrices(String ownerId) => _prices
      .watch(ownerId)
      .map((rows) => [for (final row in rows) row._toEntity()])
      .distinctLists;

  /// Adds [prices] in place of those with an ID in [removed], and of others
  /// that they replace.
  Future<void> savePrices(
    Iterable<VendorPrice> prices, {
    Iterable<String> removed = const [],
  }) => _prices.save(prices.map(_toRow), removed: removed);

  /// Ends everything that [vendorId] charges before [date].
  Future<void> endPricesOf(String vendorId, DateTime date) =>
      _prices.endAll(vendorId, date);

  Future<void> removePricesOf(String vendorId) => _prices.removeAll(vendorId);

  static VendorPriceRow _toRow(VendorPrice price) => VendorPriceRow(
    id: price.id,
    vendorId: price.vendorId,
    mealId: price.mealId,
    weekday: price.weekday,
    startsOn: price.startsOn,
    endsOn: price.endsOn,
    pricePaise: price.pricePaise,
    dish: price.dish,
  );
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
