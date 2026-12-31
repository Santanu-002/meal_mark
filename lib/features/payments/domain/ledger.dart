import 'dart:math';

import 'package:dartx/dartx.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/price_list.dart';
import 'package:meal_mark/features/payments/domain/account.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';

/// Works out where the user stands with a vendor. None of it is saved, so it
/// is right again as soon as a mark, price or payment changes.
class Ledger {
  Ledger({
    required this.terms,
    required Iterable<VendorEntry> entries,
    required Iterable<MealMark> marks,
    required this.prices,
    required this.today,
  }) : _bill = terms.billOf(today),
       _entries = [
         for (final entry in entries)
           if (entry.vendorId == terms.vendorId) entry,
       ],
       _meals = [
         for (final mark in marks)
           if (mark.vendorId == terms.vendorId &&
               _isCounted(mark) &&
               !mark.date.isBefore(terms.countFrom) &&
               !mark.date.isAfter(today))
             mark,
       ];

  final PaymentTerms terms;
  final PriceList prices;
  final DateTime today;
  final DateRange? _bill;
  final List<VendorEntry> _entries;
  final List<MealMark> _meals;

  Account get account {
    final bill = _bill;
    final billed = [
      for (final mark in _meals)
        if (_costOf(mark) case final paise?) _charge(mark.date, paise),
      for (final entry in _entriesOf({EntryKind.charge, EntryKind.fixed}))
        _charge(entry.date, entry.amountPaise),
    ];
    final (:unpaid, :advance) = _settle([
      for (final entry in _entriesOf({EntryKind.openingDue}))
        (date: entry.date, paise: entry.amountPaise, isDue: true),
      ...billed,
    ]);

    return Account(
      unpaid: unpaid,
      advance: advance,
      bill: bill,
      billTotal: bill == null
          ? 0
          : _sum(billed.where((charge) => !charge.date.isBefore(bill.from))),
      unpricedMeals: _meals.count((mark) => _costOf(mark) == null),
    );
  }

  /// Pays for [charges] in order of their dates. A later charge can use every
  /// credit an earlier one can, so this always pays for as much as possible.
  ({List<Charge> unpaid, int advance}) _settle(List<Charge> charges) {
    final credits = [
      for (final entry in _entries)
        if (entry.kind.isCredit) _Credit(entry.amountPaise, entry.useFrom),
    ];
    int take(int paise, {DateTime? date}) {
      var left = paise;
      for (final credit in credits) {
        left -= credit.take(left, date: date);
      }
      return left;
    }

    final unpaid = [
      // The sort is stable, so an opening due comes first on its date.
      for (final charge in charges.sortedBy((charge) => charge.date))
        if (take(charge.paise, date: charge.date) case final left when left > 0)
          (date: charge.date, paise: left, isDue: charge.isDue),
    ];
    // What the vendor gave back can come from any payment that is left.
    for (final refund in _entriesOf({EntryKind.refund})) {
      final left = take(refund.amountPaise);
      if (left > 0) unpaid.add((date: refund.date, paise: left, isDue: true));
    }
    return (unpaid: unpaid, advance: credits.sumBy((credit) => credit.paise));
  }

  /// Someone who pays in advance does not wait for the end of the bill.
  Charge _charge(DateTime date, int paise) {
    final bill = _bill;
    return (
      date: date,
      paise: paise,
      isDue: bill == null || terms.paysInAdvance || date.isBefore(bill.from),
    );
  }

  /// Null if the price is not known.
  int? _costOf(MealMark mark) {
    final usual = prices
        .find(vendorId: terms.vendorId, mealId: mark.mealId, date: mark.date)
        ?.pricePaise;
    // With a fixed amount, no plate costs extra.
    final price = usual == 0 ? 0 : mark.pricePaise ?? usual;
    return price == null
        ? null
        : (price * mark.halfPlates / Meal.onePlate).round();
  }

  Iterable<VendorEntry> _entriesOf(Set<EntryKind> kinds) =>
      _entries.where((entry) => kinds.contains(entry.kind));

  static bool _isCounted(MealMark mark) =>
      mark.status == MarkStatus.eaten ||
      mark.status == MarkStatus.skipped && mark.isCharged;

  static int _sum(Iterable<Charge> charges) =>
      charges.sumBy((charge) => charge.paise);
}

/// What is left of a payment.
class _Credit {
  _Credit(this.paise, this.useFrom);

  int paise;
  final DateTime? useFrom;

  /// Takes up to [amount] for a charge on [date], or for anything without one.
  int take(int amount, {DateTime? date}) {
    if (date != null && (useFrom?.isAfter(date) ?? false)) return 0;

    final taken = min(amount, paise);
    paise -= taken;
    return taken;
  }
}
