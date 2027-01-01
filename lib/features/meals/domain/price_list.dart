import 'package:dartx/dartx.dart';

import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';

/// Finds what a plate costs.
class PriceList {
  PriceList(Iterable<VendorPrice> prices)
    : _prices = prices.groupBy(
        (price) => (price.vendorId, price.mealId, price.isOnMenu),
      );

  final Map<(String, String?, bool), List<VendorPrice>> _prices;

  /// What is set for the meal itself comes before what is set for any meal,
  /// and a day on the menu before the usual price. Null if none is known,
  /// which is not the same as free.
  VendorPrice? find({
    required String vendorId,
    required String mealId,
    required DateTime date,
  }) {
    for (final id in [mealId, null]) {
      for (final isOnMenu in [true, false]) {
        final price = _latest((vendorId, id, isOnMenu), date);
        if (price != null) return price;
      }
    }
    return null;
  }

  /// A new menu replaces all days of the one before it, and one that ended
  /// does not bring that back.
  VendorPrice? _latest((String, String?, bool) key, DateTime date) {
    final started = (_prices[key] ?? const <VendorPrice>[])
        .where((price) => !price.startsOn.isAfter(date))
        .toList();
    final latest = started.maxBy((price) => price.startsOn)?.startsOn;
    return started.firstOrNullWhere(
      (price) =>
          price.startsOn == latest &&
          (price.weekday ?? date.weekday) == date.weekday &&
          !(price.endsOn?.isBefore(date) ?? false),
    );
  }
}

extension PriceChanges on Iterable<VendorPrice> {
  /// The menus of a vendor among them, each as the prices of its days.
  List<List<VendorPrice>> get menus =>
      where((price) => price.isOnMenu)
          .groupBy((price) => (price.mealId, price.startsOn))
          .values
          .toList();

  /// These prices once [added] take the place of those they replace.
  List<VendorPrice> changed({required List<VendorPrice> added}) => [
    for (final price in this)
      if (!added.any(price.replaces)) price,
    ...added,
  ];
}
