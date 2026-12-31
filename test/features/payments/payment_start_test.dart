import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/payment_start.dart';

void main() {
  final december22 = DateTime.utc(2026, 12, 22);
  final today = DateTime.utc(2026, 12, 31);
  final lunch = Meal(
    id: 'lunch',
    name: 'Lunch',
    icon: MealIcon.lunch,
    startsOn: today,
  ).withVendor('sharma');
  final setup = PaymentSetup(
    vendorId: 'sharma',
    countFrom: today,
    billFrom: DateTime.utc(2026, 12),
    pricePaise: 8000,
    paid: PaidAnswer.paid,
    paidPaise: 300000,
    paidOn: december22,
    useFrom: december22,
  );
  PaymentStart start({
    PaymentSetup? answers,
    List<Meal>? meals,
    List<HolidayRule> rules = const [],
    List<MealMark> marks = const [],
  }) => PaymentStart(
    answers ?? setup,
    meals: meals ?? [lunch],
    rules: rules,
    marks: marks,
    today: today,
  );
  MealMark mark(int day, MarkStatus status) => MealMark(
    mealId: 'lunch',
    date: DateTime.utc(2026, 12, day),
    status: status,
    halfPlates: 2,
    vendorId: 'sharma',
  );

  test('marks the meals since then, and works out what is left', () {
    final result = start();
    // The 22nd to the 30th. Today is marked as usual.
    expect(result.pastMarks, hasLength(9));
    expect(result.pastMarks.every((mark) => mark.isAutomatic), isTrue);
    expect(result.account.advance, 300000 - 9 * 8000);
  });

  test('counts the usual plates', () {
    final result = start(meals: [lunch.copyWith(halfPlates: 3)]);
    expect(result.account.advance, 300000 - 9 * 12000);
  });

  test('leaves out holidays, days off and meals from others', () {
    final result = start(
      rules: [
        HolidayRule(
          id: 'away',
          dates: HolidayDates.range(
            from: DateTime.utc(2026, 12, 25),
            to: DateTime.utc(2026, 12, 26),
          ),
        ),
      ],
      meals: [
        lunch,
        lunch.copyWith(id: 'dinner').withVendor('verma'),
        lunch.copyWith(id: 'removed', isArchived: true),
      ],
    );
    expect(result.pastMarks.map((mark) => mark.date.day), [
      22, 23, 24, 27, 28, 29, 30, //
    ]);
    expect(result.account.advance, 300000 - 7 * 8000);
  });

  test('leaves out every second week, although only the next is known', () {
    final result = start(
      rules: [
        HolidayRule(
          id: 'saturday',
          dates: HolidayDates.alternate(from: DateTime.utc(2027, 1, 9)),
        ),
      ],
    );
    expect(result.pastMarks, hasLength(8));
    expect(result.pastMarks.map((mark) => mark.date.day), isNot(contains(26)));
  });

  test('never replaces what the user marked, skipped or cleared', () {
    final result = start(
      marks: [
        mark(22, MarkStatus.eaten).copyWith(halfPlates: 4),
        mark(23, MarkStatus.skipped),
        mark(24, MarkStatus.cleared),
      ],
    );
    expect(result.pastMarks, hasLength(6));
    expect(result.account.advance, 300000 - 2 * 8000 - 6 * 8000);
  });

  test('leaves days blank that were not marked by hand in the app', () {
    final added = lunch.copyWith(startsOn: DateTime.utc(2026, 12, 25));
    expect(start(meals: [added]).pastMarks, hasLength(3));
    expect(
      start(meals: [added.copyWith(isBlankNotTaken: false)]).pastMarks,
      hasLength(9),
    );
  });

  test('shows more to pay once it is used up', () {
    final account = start(answers: setup.copyWith(paidPaise: 50000)).account;
    expect(account.advance, 0);
    expect(account.due, 9 * 8000 - 50000);
  });

  test('charges a fixed amount for the whole bill instead', () {
    final result = start(
      answers: setup.copyWith(charging: Charging.fixed, pricePaise: 250000),
    );
    expect(result.pastMarks, hasLength(9));
    expect(result.account.advance, 50000);
  });

  test('marks nothing for meals that are still to come', () {
    for (final answers in [
      setup.copyWith(useFrom: today),
      setup.copyWith(useFrom: today.plusDays(2)),
      setup.copyWith(paid: PaidAnswer.after),
    ]) {
      expect(start(answers: answers).pastMarks, isEmpty);
    }
  });
}
