import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';

void main() {
  final today = DateTime.utc(2026, 12, 31);
  final setup = PaymentSetup(
    vendorId: 'sharma',
    countFrom: today,
    billFrom: DateTime.utc(2026, 12),
    pricePaise: 8000,
  );
  final paid = setup.copyWith(
    paid: PaidAnswer.paid,
    paidPaise: 300000,
    paidOn: today,
    useFrom: today,
    owedPaise: 20000,
  );

  test('paid in advance for later is a payment for those meals', () {
    final entry = paid
        .copyWith(useFrom: DateTime.utc(2027, 1, 2))
        .entries
        .single;
    expect(entry.kind, EntryKind.payment);
    expect(entry.amountPaise, 300000);
    expect(entry.date, today);
    expect(entry.useFrom, DateTime.utc(2027, 1, 2));
    expect(paid.newTerms.paysInAdvance, isTrue);
  });

  test('meals before those that are paid ahead can have a price', () {
    final later = paid.copyWith(useFrom: DateTime.utc(2027, 2));
    expect(later.newTerms.fixedFrom, DateTime.utc(2026, 12));
    final fixed = later.copyWith(charging: Charging.fixed);
    expect(fixed.newTerms.fixedFrom, DateTime.utc(2027, 2));
  });

  test('paid earlier counts in full, from the date it applies', () {
    final december22 = DateTime.utc(2026, 12, 22);
    final earlier = paid.copyWith(paidOn: december22, useFrom: december22);
    expect(earlier.paysForPast, isTrue);
    expect(earlier.newTerms.countFrom, december22);
    expect(earlier.entries.single.amountPaise, 300000);
  });

  test('a fixed amount paid earlier counts in full, with its whole bill', () {
    final earlier = paid.copyWith(
      charging: Charging.fixed,
      paidOn: DateTime.utc(2026, 12, 5),
      useFrom: DateTime.utc(2026, 12, 5),
    );
    expect(earlier.entries.single.amountPaise, 300000);
    expect(earlier.entries.single.useFrom, DateTime.utc(2026, 12));
    expect(earlier.newTerms.fixedFrom, DateTime.utc(2026, 12));
    expect(earlier.pricesFrom(today).single.pricePaise, 0);
  });

  test('old dues are owed, and hidden amounts are not used', () {
    final owes = paid.copyWith(paid: PaidAnswer.owes);
    expect(owes.entries.single.kind, EntryKind.openingDue);
    expect(owes.entries.single.amountPaise, 20000);
    expect(owes.newTerms.paysInAdvance, isFalse);
  });

  test('nothing is saved for someone who has not paid yet', () {
    for (final answer in [PaidAnswer.later, PaidAnswer.after]) {
      expect(paid.copyWith(paid: answer).entries, isEmpty);
    }
  });

  test('a price that is not known is not saved', () {
    expect(setup.copyWith(pricePaise: null).pricesFrom(today), isEmpty);
  });

  group('changing how a vendor is paid', () {
    final january20 = DateTime.utc(2027, 1, 20);
    final february = DateTime.utc(2027, 2);
    final perPlate = setup.newTerms;
    final fixed = perPlate.copyWith(
      charging: Charging.fixed,
      fixedPaise: 300000,
      fixedFrom: DateTime.utc(2027),
    );
    final toPlates = PaymentSetup.of(fixed)
        .copyWith(charging: Charging.perPlate, pricePaise: 8000);

    test('to a fixed amount starts with the next whole bill', () {
      final change = PaymentSetup.of(perPlate)
          .copyWith(charging: Charging.fixed, pricePaise: 300000)
          .changing(perPlate, january20);

      expect(change.startsOn, february);
      expect(change.lastBill, isNull);
      expect(change.terms.fixedFrom, february);
      expect(
        change.prices!.map(
          (price) => (price.mealId, price.startsOn, price.pricePaise),
        ),
        [(null, february, 0)],
      );
    });

    test('to plates first charges the running bill, if it was not', () {
      final change = toPlates.changing(fixed, january20);

      expect(change.lastBill!.amountPaise, 300000);
      expect(change.lastBill!.date, DateTime.utc(2027, 1, 31));
      expect(change.prices!.single.startsOn, february);
    });

    test('to plates waits for the end of a bill paid in advance', () {
      final change = toPlates.changing(
        fixed.copyWith(paysInAdvance: true, fixedFrom: february),
        january20,
      );

      expect(change.lastBill, isNull);
      expect(change.prices!.single.startsOn, february);
    });

    test('and back again on the same day starts on the same date', () {
      final first = PaymentSetup.of(perPlate)
          .copyWith(charging: Charging.fixed, pricePaise: 300000)
          .changing(perPlate, january20);
      final second = toPlates.changing(first.terms, january20);

      expect(second.lastBill, isNull);
      expect(second.prices!.single.startsOn, february);
    });

    test('to weekly bills charges no day twice', () {
      final change = PaymentSetup.of(fixed)
          .withCycle(BillCycle.weekly, january20)
          .changing(fixed, january20);

      expect(change.lastBill!.date, DateTime.utc(2027, 1, 31));
      // January 31 is a Sunday, and the weeks start on Mondays.
      expect(change.startsOn, february);
      expect(change.prices, isNull);
      expect(change.terms.billsToCharge(DateTime.utc(2027, 2, 6)), isEmpty);
      expect(
        change.terms.billsToCharge(DateTime.utc(2027, 2, 7)).single.from,
        february,
      );
    });

    test('changes nothing else for the same answers, or for plates', () {
      expect(PaymentSetup.of(fixed).changing(fixed, january20).terms, fixed);
      final weekly = PaymentSetup.of(perPlate)
          .withCycle(BillCycle.weekly, january20)
          .changing(perPlate, january20);
      expect(weekly.startsOn, february);
      expect(weekly.prices, isNull);
      expect(weekly.terms.fixedFrom, perPlate.fixedFrom);
    });

    test('can also change earlier bills, if they were wrong', () {
      final weekly = PaymentSetup.of(perPlate)
          .withCycle(BillCycle.weekly, january20)
          .copyWith(keepsBills: false)
          .changing(perPlate, january20);
      expect(weekly.startsOn, isNull);
      expect(weekly.terms.pastPlans, isEmpty);
      expect(weekly.terms.billOf(january20)!.from, DateTime.utc(2027, 1, 18));
    });

    test('to a fixed amount and weekly bills waits for the running bill', () {
      final change = PaymentSetup.of(perPlate)
          .withCycle(BillCycle.weekly, january20)
          .copyWith(
            billFrom: DateTime.utc(2027, 1, 20),
            charging: Charging.fixed,
            pricePaise: 50000,
          )
          .changing(perPlate, january20);
      // The first whole week after January.
      expect(change.startsOn, DateTime.utc(2027, 2, 3));
      expect(
        change.terms.billsToCharge(DateTime.utc(2027, 2, 9)).single.from,
        DateTime.utc(2027, 2, 3),
      );
    });
  });
}
