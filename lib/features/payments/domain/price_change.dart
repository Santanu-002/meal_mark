import 'package:dartx/dartx.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/meals/domain/price_list.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/ledger.dart';

/// What saving a price would do. The effect is null if there are no meals yet.
typedef PricePreview = ({PriceEffect? effect, bool replacesOther});

/// A price or a menu that the user adds for a vendor, or puts in place of [old].
class PriceChange {
  PriceChange(
    this.terms, {
    required Iterable<VendorPrice> prices,
    required this.today,
    this.old = const [],
    this._ledger,
  }) : _others = prices.except(old).toList();

  final PaymentTerms terms;
  final DateTime today;

  /// Empty for a new one.
  final List<VendorPrice> old;

  /// The other prices and menus of the vendor.
  final List<VendorPrice> _others;
  final Ledger? _ledger;

  /// The first date it can start. An [old] one from before it stays on its
  /// dates, because the vendor charged in another way after that.
  DateTime get earliest {
    final yearAgo = today.monthAfter(-12);
    final start = old.firstOrNull?.startsOn ?? yearAgo;
    return (start.isBefore(yearAgo) ? start : yearAgo).orLater(terms.fixedFrom);
  }

  PricePreview previewOf(List<VendorPrice> added) => (
    effect: _ledger?.effectOf(PriceList(_others.changed(added: added))),
    replacesOther: _others.any((price) => added.any(price.replaces)),
  );
}
