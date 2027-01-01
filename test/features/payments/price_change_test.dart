import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/price_change.dart';

void main() {
  final today = DateTime.utc(2027, 1, 15);
  final yearAgo = DateTime.utc(2026);

  VendorPrice priceFrom(DateTime startsOn, {int? weekday}) => VendorPrice(
    id: '$startsOn $weekday',
    vendorId: 'sharma',
    weekday: weekday,
    startsOn: startsOn,
    pricePaise: 8000,
  );

  PriceChange change({
    DateTime? fixedFrom,
    List<VendorPrice> prices = const [],
    List<VendorPrice> old = const [],
  }) => PriceChange(
    PaymentTerms(
      vendorId: 'sharma',
      countFrom: yearAgo,
      billFrom: yearAgo,
      fixedFrom: fixedFrom ?? DateTime.utc(2025),
    ),
    prices: prices,
    today: today,
    old: old,
  );

  test('a new price starts a year ago at the earliest', () {
    expect(change().earliest, yearAgo);
  });

  test('an older one can keep its date', () {
    final older = DateTime.utc(2025, 6);
    expect(change(old: [priceFrom(older)]).earliest, older);
  });

  test('none starts while the vendor charged in another way', () {
    final fixedFrom = DateTime.utc(2026, 12);
    expect(change(fixedFrom: fixedFrom).earliest, fixedFrom);
    expect(
      change(fixedFrom: fixedFrom, old: [priceFrom(yearAgo)]).earliest,
      fixedFrom,
    );
  });

  test('says if it replaces another, but not the one it changes', () {
    final menu = [
      for (final day in [1, 2]) priceFrom(today, weekday: day),
    ];
    final added = [priceFrom(today, weekday: 3)];
    expect(change(prices: menu).previewOf(added).replacesOther, isTrue);
    expect(
      change(prices: menu, old: menu).previewOf(added).replacesOther,
      isFalse,
    );
    // The usual price from the same date is not part of the menu.
    expect(
      change(prices: [priceFrom(today)]).previewOf(added).replacesOther,
      isFalse,
    );
  });
}
