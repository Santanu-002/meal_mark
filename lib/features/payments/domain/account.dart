import 'package:dartx/dartx.dart';
import 'package:equatable/equatable.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';

/// Something to pay for on a date. It is not due yet while its bill still runs.
typedef Charge = ({DateTime date, int paise, bool isDue});

/// Where the user stands with a vendor today. Due and advance are apart,
/// because an advance may be for later meals only.
class Account extends Equatable {
  const Account({
    required this.unpaid,
    required this.advance,
    required this.bill,
    required this.billTotal,
    required this.unpricedMeals,
  });

  final List<Charge> unpaid;
  final int advance;

  /// The dates of the current bill, if there are bills.
  final DateRange? bill;

  /// Everything on the current bill so far, paid or not.
  final int billTotal;

  /// Meals that do not count, because their price is not known.
  final int unpricedMeals;

  int get totalUnpaid => unpaid.sumBy((charge) => charge.paise);

  /// To be paid now.
  int get due =>
      unpaid.where((charge) => charge.isDue).sumBy((charge) => charge.paise);

  /// To be paid when the current bill ends.
  int get dueLater => totalUnpaid - due;

  int unpaidBefore(DateTime date) => unpaid
      .where((charge) => charge.date.isBefore(date))
      .sumBy((charge) => charge.paise);

  bool get isSettled => totalUnpaid == 0 && advance == 0 && unpricedMeals == 0;

  @override
  List<Object?> get props => [unpaid, advance, bill, billTotal, unpricedMeals];
}
