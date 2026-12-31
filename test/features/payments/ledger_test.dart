import 'dart:math';

import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/meals/domain/price_list.dart';
import 'package:meal_mark/features/payments/domain/account.dart';
import 'package:meal_mark/features/payments/domain/bill.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';
import 'package:meal_mark/features/payments/domain/ledger.dart';

void main() {
  final january = DateTime.utc(2027);
  final after = PaymentTerms(
    vendorId: 'sharma',
    countFrom: DateTime.utc(2026, 12, 31),
    billFrom: january,
    fixedFrom: january,
  );
  final inAdvance = after.copyWith(paysInAdvance: true);
  final eightyRupees = VendorPrice(
    id: 'p',
    vendorId: 'sharma',
    startsOn: DateTime.utc(2026),
    pricePaise: 8000,
  );

  MealMark eaten(DateTime date, {int halfPlates = 2}) => MealMark(
    mealId: 'lunch',
    date: date,
    status: MarkStatus.eaten,
    halfPlates: halfPlates,
    vendorId: 'sharma',
  );
  VendorEntry entry(
    EntryKind kind,
    int rupees,
    DateTime date, {
    DateTime? useFrom,
  }) => VendorEntry(
    id: '$kind$date',
    vendorId: 'sharma',
    kind: kind,
    amountPaise: rupees * 100,
    date: date,
    useFrom: useFrom,
  );

  Ledger ledger(
    PaymentTerms terms, {
    List<MealMark> marks = const [],
    List<VendorEntry> entries = const [],
    List<VendorPrice>? prices,
    DateTime? today,
  }) => Ledger(
    terms: terms,
    entries: entries,
    marks: marks,
    prices: PriceList(prices ?? [eightyRupees]),
    today: today ?? DateTime.utc(2027, 1, 2),
  );

  Account account(
    PaymentTerms terms, {
    List<MealMark> marks = const [],
    List<VendorEntry> entries = const [],
    List<VendorPrice>? prices,
    DateTime? today,
  }) => ledger(
    terms,
    marks: marks,
    entries: entries,
    prices: prices,
    today: today,
  ).account;

  group('bills', () {
    final february2 = DateTime.utc(2027, 2, 2);

    test('go on from the one before, newest first', () {
      final [february, first, december] = ledger(
        after,
        marks: [eaten(january), eaten(february2)],
        entries: [
          entry(EntryKind.openingDue, 200, DateTime.utc(2026, 12, 31)),
          entry(EntryKind.payment, 500, DateTime.utc(2027, 1, 5)),
        ],
        today: february2,
      ).bills;

      expect(december.opening, 0);
      expect(december.closing, 20000);
      expect(first.dates, january.wholeMonth);
      expect(first.opening, 20000);
      expect(first.entryTotals, {EntryKind.payment: -50000});
      expect(first.closing, -22000);
      expect(february.closing, -14000);
      expect(first.isRunning(february2), isFalse);
      expect(february.isRunning(february2), isTrue);
    });

    test('include a payment from before the meals count', () {
      final bills = ledger(
        inAdvance,
        entries: [entry(EntryKind.payment, 100, DateTime.utc(2026, 11, 20))],
      ).bills;
      expect(bills, hasLength(3));
      expect(bills.first.closing, -10000);
    });

    test('leave a payment for later meals to the bill of those', () {
      final [february, first, _] = ledger(
        after,
        marks: [eaten(january)],
        entries: [
          entry(
            EntryKind.payment,
            3000,
            DateTime.utc(2027, 1, 31),
            useFrom: DateTime.utc(2027, 2),
          ),
        ],
        today: february2,
      ).bills;
      expect(first.closing, 8000);
      expect(february.closing, -292000);
    });

    test('say what keeps them from matching a total', () {
      final [february, first, _] = ledger(
        after.copyWith(
          charging: Charging.fixed,
          fixedPaise: 300000,
          fixedFrom: DateTime.utc(2027, 2),
        ),
        marks: [eaten(january)],
        prices: [],
        today: february2,
      ).bills;
      expect((first.unpricedMeals, first.awaitsFixed), (1, false));
      expect((february.unpricedMeals, february.unpricedBefore), (0, 1));
      expect(february.awaitsFixed, isTrue);
    });

    test('are months for someone without bills', () {
      final bills = ledger(after.copyWith(cycle: BillCycle.none)).bills;
      expect(bills.first.dates, january.wholeMonth);
    });

    test('show skipped meals, and count unknown prices', () {
      final skipped = eaten(january).copyWith(status: MarkStatus.skipped);
      Bill billOf(List<VendorPrice>? prices) => ledger(
        after,
        marks: [skipped, eaten(DateTime.utc(2027, 1, 2))],
        prices: prices,
      ).bills.first;

      expect(billOf(null).lines.map((line) => line.paise), [0, 8000]);
      expect(billOf(null).meals, hasLength(1));
      expect(billOf([]).unpricedMeals, 1);
      expect(billOf([]).closing, 0);
    });

    test('are corrected to the total of the vendor, on their last day', () {
      final marks = [eaten(january)];
      final entries = <VendorEntry>[];
      Bill first() => ledger(
        after,
        marks: marks,
        entries: entries,
        today: february2,
      ).bills[1];

      for (final (total, kind, paise) in [
        (10000, EntryKind.correctionUp, 2000),
        (-5000, EntryKind.correctionDown, 15000),
      ]) {
        final correction = first().correctionTo(
          total,
          vendorId: 'sharma',
          today: february2,
        )!;
        expect((correction.kind, correction.amountPaise), (kind, paise));
        expect(correction.date, DateTime.utc(2027, 1, 31));
        entries.add(correction);
        expect(first().closing, total);
      }
      expect(
        first().correctionTo(-5000, vendorId: 'sharma', today: february2),
        isNull,
      );
    });
  });

  test('a price heard late says what it changes', () {
    final marks = [
      eaten(DateTime.utc(2026, 12, 31)),
      eaten(january),
      eaten(DateTime.utc(2027, 1, 2)).copyWith(pricePaise: 7000),
    ];
    PriceEffect effect(DateTime startsOn) =>
        ledger(after, marks: marks).effectOf(
          PriceList([
            eightyRupees,
            eightyRupees.copyWith(startsOn: startsOn, pricePaise: 9000),
          ]),
        );

    expect(effect(january), (
      meals: 1,
      paise: 1000,
      unpriced: 0,
      changesMatchedBill: false,
      changesEarlierBill: false,
    ));
    expect(effect(DateTime.utc(2026, 12, 31)), (
      meals: 2,
      paise: 2000,
      unpriced: 0,
      changesMatchedBill: false,
      changesEarlierBill: true,
    ));
    expect(effect(DateTime.utc(2027, 1, 3)).meals, 0);
  });

  test('a price that goes is no saving, and a matched total is noticed', () {
    final effect = ledger(
      after,
      marks: [eaten(january)],
      entries: [entry(EntryKind.correctionUp, 20, DateTime.utc(2027, 1, 2))],
    ).effectOf(PriceList(const []));
    expect((effect.meals, effect.paise, effect.unpriced), (0, 0, 1));
    expect(effect.changesMatchedBill, isTrue);
  });

  test('a fixed amount after the running bill is not on it', () {
    final result = account(
      after.copyWith(cycle: BillCycle.weekly),
      entries: [entry(EntryKind.fixed, 3000, DateTime.utc(2027, 1, 31))],
    );
    expect(result.billTotal, 0);
  });

  test('with a fixed amount, a changed price costs nothing extra', () {
    final result = account(
      after,
      marks: [eaten(january).copyWith(pricePaise: 9000)],
      prices: [eightyRupees.copyWith(pricePaise: 0)],
    );
    expect(result.isSettled, isTrue);
  });

  test('an advance for later meals does not hide an earlier due', () {
    final result = account(
      inAdvance,
      marks: [eaten(january), eaten(DateTime.utc(2027, 1, 2))],
      entries: [
        entry(EntryKind.openingDue, 200, DateTime.utc(2026, 12, 31)),
        entry(
          EntryKind.payment,
          3000,
          DateTime.utc(2026, 12, 31),
          useFrom: DateTime.utc(2027, 1, 2),
        ),
      ],
    );
    expect(result.due, 28000);
    expect(result.advance, 292000);
    expect(result.unpaidBefore(january), 20000);
  });

  test('a payment without a start date clears old dues first', () {
    final result = account(
      inAdvance,
      marks: [eaten(january)],
      entries: [
        entry(EntryKind.openingDue, 200, DateTime.utc(2026, 12, 31)),
        entry(EntryKind.payment, 250, DateTime.utc(2027, 1, 2)),
      ],
    );
    expect(result.due, 3000);
    expect(result.advance, 0);
  });

  test('paid after, only finished bills and old dues are due', () {
    final result = account(
      after,
      marks: [
        eaten(DateTime.utc(2026, 12, 31)),
        eaten(january),
        eaten(DateTime.utc(2027, 1, 2), halfPlates: 3),
      ],
      entries: [entry(EntryKind.openingDue, 50, january)],
    );
    expect(result.due, 8000 + 5000);
    expect(result.dueLater, 20000);
    expect(result.billTotal, 20000);
    expect(result.bill, january.wholeMonth);
  });

  test('extras, discounts and refunds count', () {
    final result = account(
      inAdvance,
      entries: [
        entry(EntryKind.payment, 500, january),
        entry(EntryKind.charge, 40, january),
        entry(EntryKind.discount, 10, january),
        entry(EntryKind.refund, 100, january),
        entry(EntryKind.fixed, 300, january),
      ],
    );
    expect(result.advance, 7000);
    expect(result.due, 0);
    expect(result.isSettled, isFalse);
  });

  test('getting back more than was left is a due', () {
    final result = account(
      after,
      entries: [
        entry(EntryKind.payment, 100, january, useFrom: DateTime.utc(2027, 2)),
        entry(EntryKind.refund, 150, january),
      ],
    );
    expect(result.advance, 0);
    expect(result.due, 5000);
  });

  test('counts skipped meals only if they are still charged', () {
    final skipped = eaten(january).copyWith(status: MarkStatus.skipped);
    expect(account(inAdvance, marks: [skipped]).due, 0);
    expect(
      account(inAdvance, marks: [skipped.copyWith(isCharged: true)]).due,
      8000,
    );
  });

  test('leaves out other vendors, and meals before it started', () {
    final result = account(
      inAdvance,
      marks: [
        eaten(DateTime.utc(2026, 12, 30)),
        eaten(january).copyWith(vendorId: 'other'),
        eaten(january).copyWith(status: MarkStatus.unconfirmed),
        eaten(DateTime.utc(2027, 1, 3)),
      ],
    );
    expect(result.isSettled, isTrue);
  });

  test('an unknown price is counted, not free', () {
    final result = account(inAdvance, marks: [eaten(january)], prices: []);
    expect(result.unpricedMeals, 1);
    expect(result.due, 0);
  });

  test('uses the price of the mark, the meal and then the vendor', () {
    final prices = [
      eightyRupees,
      eightyRupees.copyWith(
        startsOn: DateTime.utc(2027, 1, 2),
        pricePaise: 9000,
      ),
      eightyRupees.copyWith(mealId: 'dinner', pricePaise: 5000),
    ];
    int due(MealMark mark) =>
        account(inAdvance, marks: [mark], prices: prices).due;

    expect(due(eaten(january)), 8000);
    expect(due(eaten(DateTime.utc(2027, 1, 2))), 9000);
    expect(due(eaten(january).copyWith(mealId: 'dinner')), 5000);
    expect(due(eaten(january).copyWith(pricePaise: 6000)), 6000);
  });

  test('advance minus due is always what was paid minus what it cost', () {
    final random = Random(1);
    DateTime anyDate() => DateTime.utc(2027, 1, 1 + random.nextInt(28));
    for (var round = 0; round < 300; round++) {
      final entries = List.generate(12, (_) {
        final kind = EntryKind.values[random.nextInt(EntryKind.values.length)];
        return entry(
          kind,
          random.nextInt(500),
          anyDate(),
          useFrom: kind == EntryKind.payment && random.nextBool()
              ? anyDate()
              : null,
        );
      });
      final marks = List.generate(8, (_) => eaten(anyDate()));
      final books = ledger(
        [
          after,
          inAdvance,
          after.copyWith(cycle: BillCycle.weekly),
          after.copyWith(cycle: BillCycle.none),
        ][round % 4],
        marks: marks,
        entries: entries,
        today: DateTime.utc(2027, 1, 31),
      );
      final result = books.account;
      final bills = books.bills;
      expect(bills.first.closing, result.totalUnpaid - result.advance);
      expect(bills.last.opening, 0);
      for (final (index, bill) in bills.skip(1).indexed) {
        expect(bills[index].opening, bill.closing);
      }

      final paid = entries.fold(
        0,
        (sum, entry) =>
            sum + (entry.kind.isCredit ? 1 : -1) * entry.amountPaise,
      );
      expect(result.advance - result.totalUnpaid, paid - marks.length * 8000);
      expect(result.advance, isNonNegative);
      expect(result.dueLater, isNonNegative);
    }
  });
}
