import 'package:dartx/dartx.dart';

import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';

/// Finds what a plate costs.
class PriceList {
  PriceList(Iterable<VendorPrice> prices)
    : _prices = prices.groupBy((price) => (price.vendorId, price.mealId));

  final Map<(String, String?), List<VendorPrice>> _prices;

  /// The price of the meal itself comes before the vendor's price for any
  /// meal. Null if none is known, which is not the same as free.
  VendorPrice? find({
    required String vendorId,
    required String mealId,
    required DateTime date,
  }) => _latest((vendorId, mealId), date) ?? _latest((vendorId, null), date);

  VendorPrice? _latest((String, String?) key, DateTime date) =>
      (_prices[key] ?? const <VendorPrice>[])
          .where((price) => !price.startsOn.isAfter(date))
          .maxBy((price) => price.startsOn);
}
