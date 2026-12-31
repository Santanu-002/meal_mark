import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/meals/domain/past_marks.dart';
import 'package:meal_mark/features/meals/domain/price_list.dart';
import 'package:meal_mark/features/payments/domain/account.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';
import 'package:meal_mark/features/payments/domain/ledger.dart';

/// Everything to save for a vendor whose payments are tracked from now on. What
/// was paid for past meals is used up by marking those.
class PaymentStart {
  PaymentStart(
    this.setup, {
    required List<Meal> meals,
    required List<HolidayRule> rules,
    required DateTime today,
    List<MealMark> marks = const [],
  }) : _today = today,
       _marks = marks,
       pastMarks = switch (setup.useFrom) {
         final from? when setup.paid == PaidAnswer.paid => findPastMarks(
           vendorId: setup.vendorId,
           from: from,
           today: today,
           meals: meals,
           rules: rules,
           marks: marks,
         ),
         _ => const [],
       };

  final PaymentSetup setup;

  /// Meals to mark as eaten.
  final List<MealMark> pastMarks;
  final DateTime _today;
  final List<MealMark> _marks;

  PaymentTerms get terms => setup.newTerms;

  late final List<VendorPrice> prices = setup.pricesFrom(terms.countFrom);

  late final List<VendorEntry> entries = setup.entries;

  /// Where the user will stand once this is saved.
  Account get account => Ledger(
    terms: terms,
    prices: PriceList(prices),
    today: _today,
    entries: [
      ...entries,
      for (final bill in terms.billsToCharge(_today)) terms.fixedEntryOf(bill),
    ],
    // Those that were only planned are in both.
    marks: {
      for (final mark in [..._marks, ...pastMarks])
        (mark.mealId, mark.date): mark,
    }.values,
  ).account;
}
