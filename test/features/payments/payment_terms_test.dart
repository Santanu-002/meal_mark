import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';

void main() {
  PaymentTerms terms(
    BillCycle cycle, {
    DateTime? billFrom,
    DateTime? fixedFrom,
    int cycleDays = 10,
  }) => PaymentTerms(
    vendorId: 'sharma',
    countFrom: DateTime.utc(2027),
    billFrom: billFrom ?? DateTime.utc(2027),
    fixedFrom: fixedFrom ?? DateTime.utc(2027),
    cycle: cycle,
    cycleDays: cycleDays,
  );

  String billOn(PaymentTerms terms, int month, int day) {
    final bill = terms.billOf(DateTime.utc(2027, month, day))!;
    // Every day of a bill is in that same bill.
    for (
      var date = bill.from;
      !date.isAfter(bill.to);
      date = date.plusDays(1)
    ) {
      expect(terms.billOf(date), bill);
    }
    return '${bill.from.isoDate} ${bill.to.isoDate}';
  }

  test('weekly bills start on the same weekday, also before the first', () {
    final weekly = terms(BillCycle.weekly, billFrom: DateTime.utc(2027, 1, 6));
    expect(billOn(weekly, 1, 12), '2027-01-06 2027-01-12');
    expect(billOn(weekly, 1, 5), '2026-12-30 2027-01-05');
  });

  test('twice a month', () {
    final twice = terms(BillCycle.twiceAMonth);
    expect(billOn(twice, 2, 15), '2027-02-01 2027-02-15');
    expect(billOn(twice, 2, 16), '2027-02-16 2027-02-28');
  });

  group('another plan', () {
    final january20 = DateTime.utc(2027, 1, 20);
    final monthly = terms(BillCycle.monthly);
    BillPlan plan(BillCycle cycle) => BillPlan(
      cycle: cycle,
      billFrom: DateTime.utc(2027, 1, 6),
      cycleDays: 10,
    );

    test('starts after the running bill, with a shorter one', () {
      final weekly = monthly.withNextPlan(plan(BillCycle.weekly), january20);
      expect(weekly.planStartsAfter(january20), DateTime.utc(2027, 2));
      expect(billOn(weekly, 1, 31), '2027-01-01 2027-01-31');
      expect(billOn(weekly, 2, 1), '2027-02-01 2027-02-02');
      expect(billOn(weekly, 2, 3), '2027-02-03 2027-02-09');
      expect(weekly.firstBillFrom(DateTime.utc(2027, 2)).day, 3);
    });

    test('can change again, or go back, before it starts', () {
      final weekly = monthly.withNextPlan(plan(BillCycle.weekly), january20);
      final twice = weekly.withNextPlan(plan(BillCycle.everyDays), january20);
      expect(twice.pastPlans, hasLength(1));
      expect(weekly.withNextPlan(monthly.billPlan, january20), monthly);
    });

    test('keeps the bills before one that did not last a day', () {
      final february1 = DateTime.utc(2027, 2);
      final none = monthly.withNextPlan(plan(BillCycle.none), january20);
      final weekly = none.withNextPlan(plan(BillCycle.weekly), february1);
      expect(weekly.pastPlans, none.pastPlans);
      expect(billOn(weekly, 1, 31), '2027-01-01 2027-01-31');
      expect(none.withNextPlan(monthly.billPlan, february1), monthly);
    });

    test('leaves every day in one period, whatever came before', () {
      var changed = monthly;
      for (final (index, cycle) in [
        BillCycle.none,
        BillCycle.weekly,
        BillCycle.twiceAMonth,
        BillCycle.everyDays,
        BillCycle.none,
        BillCycle.monthly,
      ].indexed) {
        changed = changed.withNextPlan(
          plan(cycle),
          DateTime.utc(2027, 2 + index * 2, 11),
        );
      }
      expect(changed.pastPlans, hasLength(6));

      var period = changed.periodOf(DateTime.utc(2027));
      while (period.from.isBefore(DateTime.utc(2028, 6))) {
        for (
          var date = period.from;
          !date.isAfter(period.to);
          date = date.plusDays(1)
        ) {
          expect(changed.periodOf(date), period);
        }
        final next = changed.periodOf(period.to.plusDays(1));
        expect(next.from, period.to.plusDays(1));
        period = next;
      }
    });
  });

  test('every few days', () {
    final every = terms(BillCycle.everyDays);
    expect(billOn(every, 1, 10), '2027-01-01 2027-01-10');
    expect(billOn(every, 1, 11), '2027-01-11 2027-01-20');
  });

  test('monthly bills from the 31st use the last day of shorter months', () {
    final monthly = terms(
      BillCycle.monthly,
      billFrom: DateTime.utc(2027, 1, 31),
    );
    expect(billOn(monthly, 1, 30), '2026-12-31 2027-01-30');
    expect(billOn(monthly, 2, 10), '2027-01-31 2027-02-27');
    expect(billOn(monthly, 2, 28), '2027-02-28 2027-03-30');
    expect(billOn(monthly, 4, 30), '2027-04-30 2027-05-30');
  });

  test('without a cycle there is no bill', () {
    expect(terms(BillCycle.none).billOf(DateTime.utc(2027)), isNull);
  });

  group('a fixed amount is charged', () {
    final monthly = terms(BillCycle.monthly)
        .copyWith(charging: Charging.fixed, fixedPaise: 300000);
    List<String> charged(PaymentTerms terms, DateTime today) => [
      for (final bill in terms.billsToCharge(today))
        terms.chargeDateOf(bill).isoDate,
    ];

    test('at the start of each bill if paid in advance', () {
      expect(
        charged(monthly.copyWith(paysInAdvance: true), DateTime.utc(2027, 3)),
        ['2027-01-01', '2027-02-01', '2027-03-01'],
      );
    });

    test('at the end if paid after', () {
      expect(charged(monthly, DateTime.utc(2027, 1, 30)), isEmpty);
      expect(charged(monthly, DateTime.utc(2027, 1, 31)), ['2027-01-31']);
    });

    test('never twice for the same days after the cycle changed', () {
      final weekly = monthly.copyWith(
        cycle: BillCycle.weekly,
        paysInAdvance: true,
        fixedFrom: DateTime.utc(2027, 2),
      );
      // Weeks start on Friday 1 January.
      expect(charged(weekly, DateTime.utc(2027, 2, 13)), [
        '2027-02-05',
        '2027-02-12',
      ]);
    });

    test('not per plate, or without bills', () {
      expect(charged(terms(BillCycle.monthly), DateTime.utc(2027, 5)), isEmpty);
      expect(
        charged(monthly.copyWith(cycle: BillCycle.none), DateTime.utc(2027, 5)),
        isEmpty,
      );
    });
  });
}
