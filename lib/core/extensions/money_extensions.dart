import 'package:intl/intl.dart';

/// Money is counted in paise, so that sums stay exact.
extension Paise on int {
  /// Such as `₹1,20,000` or `₹80.50`.
  String get asRupees => NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: this % 100 == 0 ? 0 : 2,
  ).format(this / 100);

  /// For an input, without the symbol and commas.
  String get asPlainRupees =>
      (this / 100).toStringAsFixed(this % 100 == 0 ? 0 : 2);
}

/// Reads an amount in rupees, such as `80` or `80.5`. Null if it is not one.
int? parseRupees(String text) {
  final match = RegExp(r'^(\d+)(?:\.(\d{0,2}))?$').firstMatch(text.trim());
  if (match == null) return null;

  final paise = (match[2] ?? '').padRight(2, '0');
  return int.parse(match[1]!) * 100 + int.parse(paise);
}
