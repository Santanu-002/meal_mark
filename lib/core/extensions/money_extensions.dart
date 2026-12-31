import 'package:intl/intl.dart';

const _paisePerRupee = 100;

/// Money is counted in paise, so that sums stay exact.
extension Paise on int {
  /// Such as `₹1,20,000` or `₹80.50`.
  String get asRupees => NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: this % _paisePerRupee == 0 ? 0 : 2,
  ).format(this / _paisePerRupee);

  /// For an input, without the symbol and commas.
  String get asPlainRupees => (this / _paisePerRupee).toStringAsFixed(
    this % _paisePerRupee == 0 ? 0 : 2,
  );
}

/// Reads an amount in rupees, such as `80` or `80.5`. Null if it is not one.
int? parseRupees(String text) {
  final match = RegExp(r'^(\d+)(?:\.(\d{0,2}))?$').firstMatch(text.trim());
  if (match == null) return null;

  final paise = (match[2] ?? '').padRight(2, '0');
  return int.parse(match[1]!) * _paisePerRupee + int.parse(paise);
}
