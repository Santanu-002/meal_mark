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
    leftPaise: 120000,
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

  test('paid earlier, only what is left today counts', () {
    final earlier = paid.copyWith(
      paidOn: DateTime.utc(2026, 12),
      useFrom: DateTime.utc(2026, 12),
    );
    expect(earlier.asksWhatIsLeft, isTrue);
    expect(earlier.entries.single.kind, EntryKind.openingAdvance);
    expect(earlier.entries.single.amountPaise, 120000);
  });

  test('a fixed amount paid earlier counts in full, with its whole bill', () {
    final earlier = paid.copyWith(
      charging: Charging.fixed,
      paidOn: DateTime.utc(2026, 12, 5),
      useFrom: DateTime.utc(2026, 12, 5),
    );
    expect(earlier.asksWhatIsLeft, isFalse);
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

  test('switching to a fixed amount starts with the next bill', () {
    final terms = setup.newTerms;
    final changed = PaymentSetup.of(terms)
        .copyWith(charging: Charging.fixed, pricePaise: 300000)
        .changing(terms.copyWith(paysInAdvance: true), today);
    expect(changed.fixedPaise, 300000);
    expect(changed.billsToCharge(today), isEmpty);
    expect(
      changed.billsToCharge(DateTime.utc(2027, 1, 31)).single.from,
      DateTime.utc(2027),
    );
  });
}
