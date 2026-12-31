import 'package:dartx/dartx.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/payments/domain/entities/bill_plan.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';

export 'package:meal_mark/features/payments/domain/entities/bill_plan.dart';

part 'payment_terms.freezed.dart';

enum Charging {
  perPlate,

  /// The same amount for every bill, whatever is eaten.
  fixed,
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

    /// Bills that start before it are charged already, or not at all.
    required DateTime fixedFrom,
    @Default(Charging.perPlate) Charging charging,

    /// The amount of each bill, for [Charging.fixed].
    int? fixedPaise,
    @Default(false) bool paysInAdvance,
    @Default(BillCycle.monthly) BillCycle cycle,
    @Default(PaymentTerms.usualCycleDays) int cycleDays,

    /// How often bills came before, oldest first. Each has an end.
    @Default([]) List<BillPlan> pastPlans,
  }) = _PaymentTerms;

  const PaymentTerms._();

  static const usualCycleDays = 15;
  static const cycleDayOptions = [10, 14, usualCycleDays, 20, 28, 30, 45, 60];

  BillPlan get billPlan =>
      BillPlan(cycle: cycle, billFrom: billFrom, cycleDays: cycleDays);

  /// The bill that [date] is in. Null if there was no cycle then.
  DateRange? billOf(DateTime date) =>
      _planOn(date).cycle == BillCycle.none ? null : periodOf(date);

  /// The bill that [date] is in, or its month if there was no cycle then. It is
  /// shorter next to a change of plan, so that every day is in one period.
  DateRange periodOf(DateTime date) {
    final plan = _planOn(date);
    final (:from, :to) = plan.billOf(date) ?? date.wholeMonth;
    final before = pastPlans
        .lastOrNullWhere((past) => past.until!.isBefore(date))
        ?.until;
    final until = plan.until;
    return (
      from: before == null ? from : from.orLater(before.plusDays(1)),
      to: until != null && until.isBefore(to) ? until : to,
    );
  }

  BillPlan _planOn(DateTime date) =>
      pastPlans.firstOrNullWhere((past) => !past.until!.isBefore(date)) ??
      billPlan;

  /// The day after the last past plan, if that is still to come.
  DateTime? planStartsAfter(DateTime today) => switch (pastPlans.lastOrNull) {
    BillPlan(:final until?) when !until.isBefore(today) => until.plusDays(1),
    _ => null,
  };

  /// These terms with [plan] once the running bill ends. Earlier bills keep
  /// their dates.
  PaymentTerms withNextPlan(BillPlan plan, DateTime today) {
    if (plan == billPlan) return this;

    final isWaiting = planStartsAfter(today) != null;
    final isUndone = isWaiting && plan.isSameAs(pastPlans.last);
    return copyWith(
      cycle: plan.cycle,
      billFrom: plan.billFrom,
      cycleDays: plan.cycleDays,
      pastPlans: isUndone
          ? pastPlans.dropLast(1)
          : isWaiting
          ? pastPlans
          : [
              ...pastPlans,
              billPlan.copyWith(until: billOf(today)?.to ?? today.plusDays(-1)),
            ],
    );
  }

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

  /// The bill of [today], if its fixed amount is not charged yet.
  DateRange? openFixedBill(DateTime today) {
    final bill = charging == Charging.fixed ? billOf(today) : null;
    return bill == null || bill.from.isBefore(fixedFrom) ? null : bill;
  }

  /// The first day from [date] on that starts a whole bill.
  DateTime firstBillFrom(DateTime date) {
    final bill = billPlan.billOf(date);
    return bill == null || bill.from == date ? date : bill.to.plusDays(1);
  }

  /// The same bill always gets the same ID, so that syncing cannot repeat it.
  VendorEntry fixedEntryOf(DateRange bill) => VendorEntry(
    id: const Uuid().v5(Namespace.url.value, '$vendorId/${bill.from.isoDate}'),
    vendorId: vendorId,
    kind: EntryKind.fixed,
    amountPaise: fixedPaise!,
    date: chargeDateOf(bill),
  );

  DateTime chargeDateOf(DateRange bill) => paysInAdvance ? bill.from : bill.to;

  DateRange? _after(DateRange bill) => billOf(bill.to.plusDays(1));
}
