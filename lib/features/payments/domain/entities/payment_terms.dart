import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';

part 'payment_terms.freezed.dart';

enum Charging {
  perPlate,

  /// The same amount for every bill, whatever is eaten.
  fixed,
}

/// How often the user settles up.
enum BillCycle {
  weekly,

  /// From the 1st to the 15th, and from the 16th to the end.
  twiceAMonth,
  monthly,

  /// Every [PaymentTerms.cycleDays] days.
  everyDays,

  /// No fixed time.
  none,
}

/// How a vendor is paid.
@freezed
abstract class PaymentTerms with _$PaymentTerms {
  const factory PaymentTerms({
    required String vendorId,

    /// Meals before it do not count.
    required DateTime countFrom,

    /// Any day on which a bill starts.
    required DateTime billFrom,

    /// Bills that start before it have their [fixedPaise] already.
    required DateTime fixedFrom,
    @Default(Charging.perPlate) Charging charging,

    /// The amount of each bill, for [Charging.fixed].
    int? fixedPaise,
    @Default(false) bool paysInAdvance,
    @Default(BillCycle.monthly) BillCycle cycle,
    @Default(PaymentTerms.usualCycleDays) int cycleDays,
  }) = _PaymentTerms;

  const PaymentTerms._();

  static const usualCycleDays = 15;
  static const cycleDayOptions = [10, 14, usualCycleDays, 20, 28, 30, 45, 60];

  /// The bill that [date] is in. Null without a [cycle].
  DateRange? billOf(DateTime date) => switch (cycle) {
    BillCycle.weekly => _everyDays(DateTime.daysPerWeek, date),
    BillCycle.everyDays => _everyDays(cycleDays, date),
    BillCycle.twiceAMonth when date.day <= 15 => (
      from: date.monthAfter(0),
      to: date.monthAfter(0).plusDays(14),
    ),
    BillCycle.twiceAMonth => (
      from: date.monthAfter(0).plusDays(15),
      to: date.wholeMonth.to,
    ),
    BillCycle.monthly => _monthly(date),
    BillCycle.none => null,
  };

  /// The bills whose fixed amount is due by [today] and not charged yet: when
  /// they start if paid in advance, and when they end otherwise.
  List<DateRange> billsToCharge(DateTime today) {
    final bills = <DateRange>[];
    if (charging != Charging.fixed) return bills;

    var bill = billOf(fixedFrom);
    if (bill != null && bill.from.isBefore(fixedFrom)) bill = _after(bill);
    while (bill != null && !chargeDateOf(bill).isAfter(today)) {
      bills.add(bill);
      bill = _after(bill);
    }
    return bills;
  }

  DateTime chargeDateOf(DateRange bill) => paysInAdvance ? bill.from : bill.to;

  DateRange? _after(DateRange bill) => billOf(bill.to.plusDays(1));

  DateRange _everyDays(int days, DateTime date) {
    final from = date.plusDays(-(date.difference(billFrom).inDays % days));
    return (from: from, to: from.plusDays(days - 1));
  }

  DateRange _monthly(DateTime date) {
    final thisMonth = _startIn(date);
    return date.isBefore(thisMonth)
        ? (from: _startIn(date.monthAfter(-1)), to: thisMonth.plusDays(-1))
        : (from: thisMonth, to: _startIn(date.monthAfter(1)).plusDays(-1));
  }

  /// A bill from the 31st starts on the last day of shorter months.
  DateTime _startIn(DateTime month) {
    final (:from, :to) = month.wholeMonth;
    return from.plusDays(min(billFrom.day, to.day) - 1);
  }
}
