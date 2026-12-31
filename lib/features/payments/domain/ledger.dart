import 'dart:math';

import 'package:dartx/dartx.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/meals/domain/price_list.dart';
import 'package:meal_mark/features/payments/domain/account.dart';
import 'package:meal_mark/features/payments/domain/bill.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';

/// What other prices change about [meals] that are marked already: they cost
/// [paise] more, or less if below zero. [unpriced] others lose their price.
typedef PriceEffect = ({
  int meals,
  int paise,
  int unpriced,
  bool changesEarlierBill,

  /// Whether a total that the user matched to the vendor's changes too.
  bool changesMatchedBill,
});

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
       _marks = [
         for (final mark in marks)
           if (mark.vendorId == terms.vendorId &&
               (mark.status == MarkStatus.eaten ||
                   mark.status == MarkStatus.skipped) &&
               !mark.date.isBefore(terms.countFrom) &&
               !mark.date.isAfter(today))
             mark,
       ];

  final PaymentTerms terms;
  final PriceList prices;
  final DateTime today;
  final DateRange? _bill;
  final List<VendorEntry> _entries;

  /// The meals that were eaten or skipped.
  final List<MealMark> _marks;

  /// Those to pay for.
  Iterable<MealMark> get _meals => _marks.where(_isCounted);

  Account get account {
    final bill = _bill;
    final billed = [
      for (final mark in _meals)
        if (_costOf(mark) case final paise?) _charge(mark.date, paise),
      for (final entry in _entriesOf({
        EntryKind.charge,
        EntryKind.correctionUp,
        EntryKind.fixed,
      }))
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
          : _sum(
              billed.where(
                (charge) =>
                    !charge.date.isBefore(bill.from) &&
                    !charge.date.isAfter(bill.to),
              ),
            ),
      unpricedMeals: _meals.count((mark) => _costOf(mark) == null),
    );
  }

  /// Every bill until today, newest first. Without bills, a month each. They
  /// follow the current cycle, also from before it was chosen.
  List<Bill> get bills {
    final lines = <BillLine>[
      for (final entry in _entries) EntryLine(entry),
      for (final mark in _marks)
        MealLine(
          mark,
          paise: _isCounted(mark) ? _costOf(mark) : 0,
          dish: _priceOf(mark, prices)?.dish,
        ),
    ].sortedBy((line) => line.date);
    final first = lines.firstOrNull?.date ?? today;
    final byBill = lines.groupBy((line) => _datesOf(line.date));

    final openFixed = terms.openFixedBill(today);

    final bills = <Bill>[];
    var dates = _datesOf(
      first.isBefore(terms.countFrom) ? first : terms.countFrom,
    );
    while (!dates.from.isAfter(today)) {
      bills.add(
        Bill(
          dates: dates,
          opening: bills.lastOrNull?.closing ?? 0,
          unpricedBefore: switch (bills.lastOrNull) {
            final before? => before.unpricedBefore + before.unpricedMeals,
            null => 0,
          },
          awaitsFixed: dates == openFixed,
          lines: byBill[dates] ?? const [],
        ),
      );
      dates = _datesOf(dates.to.plusDays(1));
    }
    return bills.reversed.toList();
  }

  DateRange _datesOf(DateTime date) => terms.billOf(date) ?? date.wholeMonth;

  /// What changes for the meals so far if [other] are the prices.
  PriceEffect effectOf(PriceList other) {
    final changed = [
      for (final mark in _meals)
        if (_costOf(mark, other) != _costOf(mark)) mark,
    ];
    final [unpriced, priced] = changed.partition(
      (mark) => _costOf(mark, other) == null,
    );
    final first = changed.map((mark) => mark.date).min();
    final bill = _bill;
    return (
      meals: priced.length,
      paise: priced.sumBy(
        (mark) => _costOf(mark, other)! - (_costOf(mark) ?? 0),
      ),
      unpriced: unpriced.length,
      changesMatchedBill:
          first != null &&
          _entries.any(
            (entry) => entry.kind.isCorrection && !entry.date.isBefore(first),
          ),
      changesEarlierBill:
          bill != null && changed.any((mark) => mark.date.isBefore(bill.from)),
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
  int? _costOf(MealMark mark, [PriceList? other]) {
    final usual = _priceOf(mark, other ?? prices)?.pricePaise;
    // With a fixed amount, no plate costs extra.
    final price = usual == 0 ? 0 : mark.pricePaise ?? usual;
    return price == null
        ? null
        : (price * mark.halfPlates / Meal.onePlate).round();
  }

  VendorPrice? _priceOf(MealMark mark, PriceList prices) => prices.find(
    vendorId: terms.vendorId,
    mealId: mark.mealId,
    date: mark.date,
  );

  Iterable<VendorEntry> _entriesOf(Set<EntryKind> kinds) =>
      _entries.where((entry) => kinds.contains(entry.kind));

  static bool _isCounted(MealMark mark) =>
      mark.status == MarkStatus.eaten || mark.isCharged;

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
