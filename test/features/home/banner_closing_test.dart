import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/features/home/domain/entities/banner_closing.dart';

void main() {
  final closing = BannerClosing(at: DateTime(2026, 12, 31, 22), launch: 5);

  test('a banner stays away for two days and three launches', () {
    expect(closing.isOver(DateTime(2027, 1, 2, 21, 59), launch: 7), isFalse);
  });

  test('it comes back after two days', () {
    expect(closing.isOver(DateTime(2027, 1, 2, 22), launch: 5), isTrue);
  });

  test('it comes back on the third launch', () {
    expect(closing.isOver(DateTime(2026, 12, 31, 23), launch: 8), isTrue);
  });

  test('it stays away if the clock is set back', () {
    expect(closing.isOver(DateTime(2026), launch: 5), isFalse);
  });
}
