import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/meals/domain/price_list.dart';

void main() {
  final january = DateTime.utc(2026);
  final march = DateTime.utc(2026, 3);
  VendorPrice price(int rupees, DateTime startsOn, {String? mealId}) =>
      VendorPrice(
        id: '$rupees',
        vendorId: 'sharma',
        mealId: mealId,
        startsOn: startsOn,
        pricePaise: rupees * 100,
      );
  final list = PriceList([
    price(80, january),
    price(90, march),
    price(40, march, mealId: 'breakfast'),
  ]);
  int? find(String mealId, DateTime date, {String vendorId = 'sharma'}) =>
      list.find(vendorId: vendorId, mealId: mealId, date: date)?.pricePaise;

  test('uses the latest price that has started', () {
    expect(find('lunch', DateTime.utc(2026, 2, 28)), 8000);
    expect(find('lunch', march), 9000);
  });

  test('prefers the price of the meal, once it has started', () {
    expect(find('breakfast', january), 8000);
    expect(find('breakfast', march), 4000);
  });

  group('a menu', () {
    // 2 March 2026 is a Monday.
    final monday = DateTime.utc(2026, 3, 2);
    final april = DateTime.utc(2026, 4);
    VendorPrice onDay(
      int rupees,
      int weekday, {
      DateTime? startsOn,
      DateTime? endsOn,
      String? mealId,
    }) => price(
      rupees,
      startsOn ?? march,
      mealId: mealId,
    ).copyWith(weekday: weekday, endsOn: endsOn);
    int? priceOf(List<VendorPrice> prices, DateTime date) =>
        PriceList(prices)
            .find(vendorId: 'sharma', mealId: 'lunch', date: date)
            ?.pricePaise;

    test('comes before the usual price, on its days only', () {
      final prices = [price(80, january), onDay(120, 1), price(90, april)];
      expect(priceOf(prices, monday), 12000);
      expect(priceOf(prices, monday.add(const Duration(days: 1))), 8000);
      expect(priceOf(prices, DateTime.utc(2026, 4, 6)), 12000);
    });

    test('for any meal comes after the price of the meal', () {
      final own = price(50, january, mealId: 'lunch');
      expect(priceOf([own, onDay(120, 1)], monday), 5000);
      expect(priceOf([own, onDay(120, 1, mealId: 'lunch')], monday), 12000);
    });

    test('replaces every day of the one before it', () {
      final prices = [
        price(80, january),
        onDay(120, 1, startsOn: january),
        onDay(130, 2, endsOn: DateTime.utc(2026, 3, 31)),
      ];
      expect(priceOf(prices, monday), 8000);
      // After its last day, the first menu does not come back.
      expect(priceOf(prices, DateTime.utc(2026, 4, 6)), 8000);
      expect(priceOf(prices, DateTime.utc(2026, 4, 7)), 8000);
    });
  });

  test('a changed price takes the place of the same one only', () {
    final menu = price(120, march).copyWith(weekday: 1);
    final changed = [
      price(80, march),
      price(40, march, mealId: 'lunch'),
      menu,
    ].changed(added: [price(90, march)]);
    expect(changed.map((price) => price.pricePaise), [4000, 12000, 9000]);
  });

  test('finds nothing before the first price, or for another vendor', () {
    expect(find('lunch', DateTime.utc(2025, 12, 31)), isNull);
    expect(find('lunch', march, vendorId: 'verma'), isNull);
  });
}
