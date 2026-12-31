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

  test('finds nothing before the first price, or for another vendor', () {
    expect(find('lunch', DateTime.utc(2025, 12, 31)), isNull);
    expect(find('lunch', march, vendorId: 'verma'), isNull);
  });
}
