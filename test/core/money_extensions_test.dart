import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/extensions/money_extensions.dart';

void main() {
  test('shows rupees, and paise only if there are any', () {
    expect(8000.asRupees, '₹80');
    expect(8050.asRupees, '₹80.50');
    expect(12000000.asRupees, '₹1,20,000');
    expect(8050.asPlainRupees, '80.50');
  });

  test('reads what can be typed', () {
    expect(parseRupees('80'), 8000);
    expect(parseRupees('80.5'), 8050);
    expect(parseRupees('80.05'), 8005);
    expect(parseRupees('80.'), 8000);
    for (final text in ['', '.', '-1', '80.555', 'abc']) {
      expect(parseRupees(text), isNull);
    }
  });

  test('reads back what it shows in an input', () {
    for (final paise in [0, 1, 99, 100, 101, 8050, 1999999]) {
      expect(parseRupees(paise.asPlainRupees), paise);
    }
  });
}
