import 'package:meal_mark/core/extensions/money_extensions.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/bill.dart';

/// Text for bills.
abstract final class BillsStrings {
  static const bills = 'Bills';
  static const billsHelp = 'Each bill, day by day';
  static const bill = 'Bill';
  static const before = 'Before this bill';
  static const soFar = 'So far';
  static const atEnd = 'At the end';
  static const dayByDay = 'Day by day';
  static const nothing = 'Nothing on this bill yet.';
  static const noPrice = 'No price';

  static const setTotal = 'Their total is different';
  static const needsPrices =
      'To enter their total, first add the prices that are missing.';
  static const needsFixed =
      'The fixed amount is added when this bill ends. You can enter their '
      'total then.';
  static const totalHelp = 'Include earlier dues, and what you paid.';
  static const direction = 'By their total';
  static const matches = 'This is already your total.';

  static String directionOf({required bool isAhead}) =>
      isAhead ? 'I paid ahead' : 'I owe them';
  static String totalOn(String date) => 'Their total on $date';

  /// Below zero, it is paid ahead.
  static String balanceOf(int paise) => switch (paise) {
    0 => PaymentsStrings.nothingDue,
    > 0 => PaymentsStrings.dueOf(paise),
    _ => PaymentsStrings.advanceOf(-paise),
  };

  static String summaryOf(Bill bill) => [
    MarkingStrings.mealsOf(bill.meals.length),
    balanceOf(bill.closing),
  ].join(' · ');

  static String willAdd(int paise) => paise > 0
      ? '${paise.asRupees} will be added to this bill.'
      : '${(-paise).asRupees} will be taken off this bill.';
}
