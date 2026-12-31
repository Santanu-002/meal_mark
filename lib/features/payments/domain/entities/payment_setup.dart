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

    /// Of the payment, for one that was used before [countFrom].
    int? leftPaise,
    int? owedPaise,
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

  bool get isFixed => charging == Charging.fixed;

  bool get paysInAdvance => paid == PaidAnswer.paid || paid == PaidAnswer.later;

  /// Meals from before [countFrom] used some of it, and they are not marked. A
  /// fixed amount is charged for the whole bill instead.
  bool get asksWhatIsLeft =>
      paid == PaidAnswer.paid &&
      !isFixed &&
      (useFrom?.isBefore(countFrom) ?? false);

  /// The terms of a vendor that had none.
  PaymentTerms get newTerms {
    final start = paid == PaidAnswer.paid ? useFrom ?? countFrom : countFrom;
    final terms = _on(
      PaymentTerms(
        vendorId: vendorId,
        countFrom: countFrom,
        billFrom: billFrom,
        fixedFrom: start,
      ),
    );
    return terms.copyWith(fixedFrom: terms.billOf(start)?.from ?? start);
  }

  /// Changes [terms] to these answers. The running bill of a fixed amount stays
  /// as it was, and a new fixed amount starts with a whole bill, so that no
  /// date is charged twice. The meals in [pricedMealIds] had their own price.
  TermsChange changing(
    PaymentTerms terms,
    DateTime today, {
    Iterable<String> pricedMealIds = const [],
  }) {
    final changed = _on(terms);
    final isUnaffected = !isFixed && terms.charging != Charging.fixed;
    if (changed == terms || isUnaffected) return TermsChange(terms: changed);

    final running = terms.openFixedBill(today);
    final free = running?.to.plusDays(1) ?? terms.fixedFrom.orLater(today);
    final startsOn = isFixed ? changed.firstBillFrom(free) : free;
    return TermsChange(
      terms: changed.copyWith(fixedFrom: startsOn),
      startsOn: startsOn,
      lastBill: running == null ? null : terms.fixedEntryOf(running),
      prices: charging == terms.charging
          ? null
          : pricesFrom(startsOn, mealIds: pricedMealIds),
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

  /// The price of a plate from [date] on, also for the meals in [mealIds],
  /// which had their own. With a fixed amount, plates are free.
  List<VendorPrice> pricesFrom(
    DateTime date, {
    Iterable<String> mealIds = const [],
  }) => [
    if (isFixed ? 0 : pricePaise case final platePaise?)
      for (final mealId in {null, ...mealIds})
        VendorPrice(
          id: const Uuid().v4(),
          vendorId: vendorId,
          mealId: mealId,
          startsOn: date,
          pricePaise: platePaise,
        ),
  ];

  /// What was paid or owed before.
  List<VendorEntry> get entries => switch (paid) {
    PaidAnswer.paid when asksWhatIsLeft => [
      _entry(EntryKind.openingAdvance, leftPaise!),
    ],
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
