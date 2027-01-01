import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/entities/terms_change.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';

part 'payment_setup.freezed.dart';

/// Answers to "Have you already paid?".
enum PaidAnswer {
  paid,

  /// Pays in advance, but has not yet.
  later,

  /// Pays after the meals.
  after,

  /// Pays after the meals, and still owes something.
  owes,
}

/// The answers about paying a vendor. An amount that no longer applies stays
/// here in case the user changes their mind, but is not used.
@freezed
abstract class PaymentSetup with _$PaymentSetup {
  const factory PaymentSetup({
    required String vendorId,

    /// Meals before it do not count.
    required DateTime countFrom,

    /// Any day on which a bill starts.
    required DateTime billFrom,
    @Default(Charging.perPlate) Charging charging,

    /// Of a plate or of each bill, depending on [charging].
    int? pricePaise,
    @Default(BillCycle.monthly) BillCycle cycle,
    @Default(PaymentTerms.usualCycleDays) int cycleDays,
    PaidAnswer? paid,
    int? paidPaise,
    DateTime? paidOn,
    DateTime? useFrom,

    int? owedPaise,

    /// Whether another cycle leaves the bills until now as they are.
    @Default(true) bool keepsBills,
  }) = _PaymentSetup;

  /// The usual answers for a new vendor.
  factory PaymentSetup.usual(String vendorId, DateTime today) => PaymentSetup(
    vendorId: vendorId,
    countFrom: today,
    billFrom: today.monthAfter(0),
  );

  /// For changing [terms].
  factory PaymentSetup.of(PaymentTerms terms) => PaymentSetup(
    vendorId: terms.vendorId,
    countFrom: terms.countFrom,
    billFrom: terms.billFrom,
    charging: terms.charging,
    pricePaise: terms.fixedPaise,
    cycle: terms.cycle,
    cycleDays: terms.cycleDays,
    paid: terms.paysInAdvance ? PaidAnswer.later : PaidAnswer.after,
  );

  const PaymentSetup._();

  /// How far from today a price, a payment or a bill can start, in months.
  static const maxMonths = DateTime.monthsPerYear;

  /// Changes how often bills come, and starts them on the most likely day.
  PaymentSetup withCycle(BillCycle cycle, DateTime today) => copyWith(
    cycle: cycle,
    billFrom: switch (cycle) {
      BillCycle.weekly => today.wholeWeek(DateTime.monday).from,
      BillCycle.everyDays => today,
      _ => today.monthAfter(0),
    },
  );

  /// Changes how the vendor charges. The amount of [original] comes back with
  /// its own way of charging.
  PaymentSetup charged(
    Charging charging,
    PaymentSetup original,
    DateTime today,
  ) {
    final changed = copyWith(
      charging: charging,
      pricePaise: charging == original.charging ? original.pricePaise : null,
    );
    return changed.isFixed && cycle == BillCycle.none
        ? changed.withCycle(BillCycle.monthly, today)
        : changed;
  }

  /// Charged and billed like [other], but with its own payments.
  PaymentSetup like(PaymentSetup other) => copyWith(
    charging: other.charging,
    pricePaise: other.pricePaise,
    cycle: other.cycle,
    cycleDays: other.cycleDays,
    billFrom: other.billFrom,
  );

  BillPlan get billPlan =>
      BillPlan(cycle: cycle, billFrom: billFrom, cycleDays: cycleDays);

  bool get isFixed => charging == Charging.fixed;

  bool get paysInAdvance => paid == PaidAnswer.paid || paid == PaidAnswer.later;

  /// Whether some of what was paid is used up already.
  bool get paysForPast =>
      paid == PaidAnswer.paid && (useFrom?.isBefore(countFrom) ?? false);

  /// Whether meals on [date] are already paid for.
  bool paysFor(DateTime date) =>
      paid == PaidAnswer.paid && !(useFrom?.isAfter(date) ?? true);

  /// The terms of a vendor that had none.
  PaymentTerms get newTerms {
    final start = paid == PaidAnswer.paid ? useFrom ?? countFrom : countFrom;
    final terms = _on(
      PaymentTerms(
        vendorId: vendorId,
        countFrom: paysForPast ? start : countFrom,
        billFrom: billFrom,
        fixedFrom: start,
      ),
    );
    // Plates can have a price from the first meal on, paid ahead or not.
    final first = isFixed ? start : terms.countFrom;
    return terms.copyWith(fixedFrom: terms.billOf(first)?.from ?? first);
  }

  /// Changes [terms] to these answers. The running bill of a fixed amount stays
  /// as it was, and a new fixed amount starts with a whole bill, so that no
  /// date is charged twice.
  TermsChange changing(PaymentTerms terms, DateTime today) {
    final changed = keepsBills || billPlan == terms.billPlan
        ? _on(terms.withNextPlan(billPlan, today))
        : _on(terms.copyWith(pastPlans: const []));
    final planStart = changed.planStartsAfter(today);
    final isUnaffected = !isFixed && terms.charging != Charging.fixed;
    if (changed == terms) return TermsChange(terms: changed);
    if (isUnaffected) return TermsChange(terms: changed, startsOn: planStart);

    final running = terms.openFixedBill(today);
    final free = (running?.to.plusDays(1) ?? terms.fixedFrom.orLater(today))
        .orLater(planStart ?? today);
    final startsOn = isFixed ? changed.firstBillFrom(free) : free;
    return TermsChange(
      terms: changed.copyWith(fixedFrom: startsOn),
      startsOn: startsOn,
      lastBill: running == null ? null : terms.fixedEntryOf(running),
      prices: charging == terms.charging ? null : pricesFrom(startsOn),
    );
  }

  PaymentTerms _on(PaymentTerms terms) => terms.copyWith(
    billFrom: billFrom,
    charging: charging,
    fixedPaise: isFixed ? pricePaise : null,
    paysInAdvance: paysInAdvance,
    cycle: cycle,
    cycleDays: cycleDays,
  );

  /// The price of a plate from [date] on. With a fixed amount, plates are free.
  List<VendorPrice> pricesFrom(DateTime date) => [
    if (isFixed ? 0 : pricePaise case final platePaise?)
      VendorPrice(
        id: const Uuid().v4(),
        vendorId: vendorId,
        startsOn: date,
        pricePaise: platePaise,
      ),
  ];

  /// What was paid or owed before.
  List<VendorEntry> get entries => switch (paid) {
    PaidAnswer.paid => [
      _entry(EntryKind.payment, paidPaise!).copyWith(
        date: paidOn!,
        useFrom: isFixed ? newTerms.fixedFrom : useFrom,
      ),
    ],
    PaidAnswer.owes => [_entry(EntryKind.openingDue, owedPaise!)],
    PaidAnswer.later || PaidAnswer.after || null => [],
  };

  VendorEntry _entry(EntryKind kind, int amountPaise) => VendorEntry(
    id: const Uuid().v4(),
    vendorId: vendorId,
    kind: kind,
    amountPaise: amountPaise,
    date: countFrom,
  );
}
