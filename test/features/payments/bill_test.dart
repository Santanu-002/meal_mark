import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/payments/domain/bill.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';

void main() {
  final january = DateTime.utc(2027).wholeMonth;
  final meal = MealLine(
    MealMark(
      mealId: 'lunch',
      date: january.from,
      status: MarkStatus.eaten,
      halfPlates: 2,
    ),
    paise: 8000,
  );
  Bill bill([List<BillLine> added = const []]) =>
      Bill(dates: january, opening: 1000, lines: [meal, ...added]);
  VendorEntry? correct(Bill bill, int total, DateTime today) =>
      bill.correctionTo(total, vendorId: 'sharma', today: today);

  test('matches the total of the vendor, on its last day', () {
    final february = DateTime.utc(2027, 2, 2);
    expect(bill().closing, 9000);

    final up = correct(bill(), 10000, february)!;
    expect((up.kind, up.amountPaise), (EntryKind.correctionUp, 1000));
    expect(up.date, january.to);
    final matched = bill([EntryLine(up)]);
    expect(matched.closing, 10000);
    expect(correct(matched, 10000, february), isNull);

    final down = correct(matched, -5000, february)!;
    expect((down.kind, down.amountPaise), (EntryKind.correctionDown, 15000));
    expect(bill([EntryLine(up), EntryLine(down)]).closing, -5000);
  });

  test('matches a running bill today', () {
    final today = DateTime.utc(2027, 1, 20);
    expect(correct(bill(), 0, today)!.date, today);
  });
}
