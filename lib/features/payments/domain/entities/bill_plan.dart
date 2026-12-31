import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';

part 'bill_plan.freezed.dart';

/// How often the user settles up.
enum BillCycle {
  weekly,

  /// From the 1st to the 15th, and from the 16th to the end.
  twiceAMonth,
  monthly,

  /// Every [BillPlan.cycleDays] days.
  everyDays,

  /// No fixed time.
  none,
}

/// When bills start and end.
@freezed
abstract class BillPlan with _$BillPlan {
  const factory BillPlan({
    required BillCycle cycle,

    /// Any day on which a bill starts.
    required DateTime billFrom,
    required int cycleDays,

    /// Its last day, if another plan came after it.
    DateTime? until,
  }) = _BillPlan;

  const BillPlan._();

  /// The last day of the first bill of a month, for [BillCycle.twiceAMonth].
  static const _midMonth = 15;

  bool isSameAs(BillPlan other) => copyWith(until: other.until) == other;

  /// The bill that [date] is in. Null without a [cycle].
  DateRange? billOf(DateTime date) => switch (cycle) {
    BillCycle.weekly => _everyDays(DateTime.daysPerWeek, date),
    BillCycle.everyDays => _everyDays(cycleDays, date),
    BillCycle.twiceAMonth when date.day <= _midMonth => (
      from: date.monthAfter(0),
      to: date.monthAfter(0).plusDays(_midMonth - 1),
    ),
    BillCycle.twiceAMonth => (
      from: date.monthAfter(0).plusDays(_midMonth),
      to: date.wholeMonth.to,
    ),
    BillCycle.monthly => _monthly(date),
    BillCycle.none => null,
  };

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
