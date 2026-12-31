// ignore_for_file: type=lint
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/meals/domain/price_list.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';
import 'package:meal_mark/features/payments/domain/ledger.dart';

/// The same answers, with each group sorted once.
class FastPriceList extends PriceList {
  FastPriceList(Iterable<VendorPrice> prices) : super(prices) {
    for (final price in prices) {
      ((_groups[(price.vendorId, price.mealId, price.isOnMenu)] ??=
                  {})[price.startsOn] ??=
              [])
          .add(price);
    }
    _sorted = _groups.map(
      (key, byStart) => MapEntry(
        key,
        byStart.entries.toList()..sort((a, b) => b.key.compareTo(a.key)),
      ),
    );
  }
  final _groups = <(String, String?, bool), Map<DateTime, List<VendorPrice>>>{};
  late final Map<
    (String, String?, bool),
    List<MapEntry<DateTime, List<VendorPrice>>>
  >
  _sorted;

  @override
  VendorPrice? find({
    required String vendorId,
    required String mealId,
    required DateTime date,
  }) {
    for (final id in [mealId, null]) {
      for (final isOnMenu in [true, false]) {
        final price = _latestOf((vendorId, id, isOnMenu), date);
        if (price != null) return price;
      }
    }
    return null;
  }

  VendorPrice? _latestOf((String, String?, bool) key, DateTime date) {
    final group = _sorted[key];
    if (group == null) return null;
    for (final entry in group) {
      if (entry.key.isAfter(date)) continue;
      for (final price in entry.value) {
        if ((price.weekday ?? date.weekday) == date.weekday &&
            !(price.endsOn?.isBefore(date) ?? false))
          return price;
      }
      return null;
    }
    return null;
  }
}

String bench(void Function() run, {int n = 40, int warm = 15}) {
  final all = <double>[];
  for (var i = 0; i < n + warm; i++) {
    final watch = Stopwatch()..start();
    run();
    if (i >= warm) all.add(watch.elapsedMicroseconds / 1000);
  }
  all.sort();
  return 'median ${all[all.length ~/ 2].toStringAsFixed(2)}  worst ${all.last.toStringAsFixed(2)}';
}

void main() {
  var asserts = false;
  assert(asserts = true);
  print('asserts: $asserts');
  final now = DateTime.now().dateOnly;
  for (final (name, days) in [
    ('1 month', 30),
    ('1 year', 365),
    ('3 years', 1095),
  ]) {
    final first = now.plusDays(-days + 1);
    const vendorOf = [0, 1, 0, 2, 3];
    final marks = [
      for (var d = 0; d < days; d++)
        for (var m = 0; m < 5; m++)
          MealMark(
            mealId: 'm$m',
            date: first.plusDays(d),
            status: (d * 5 + m) % 13 == 0
                ? MarkStatus.skipped
                : MarkStatus.eaten,
            halfPlates: 2,
            vendorId: 'v${vendorOf[m]}',
            isAutomatic: true,
          ),
    ];
    final prices = [
      for (var d = 0; d < days; d += 120) ...[
        VendorPrice(
          id: 'a$d',
          vendorId: 'v0',
          startsOn: first.plusDays(d),
          pricePaise: 6000 + d,
        ),
        VendorPrice(
          id: 'b$d',
          vendorId: 'v0',
          mealId: 'm2',
          startsOn: first.plusDays(d),
          pricePaise: 3000 + d,
        ),
        VendorPrice(
          id: 'c$d',
          vendorId: 'v3',
          startsOn: first.plusDays(d),
          pricePaise: 2000 + d,
        ),
      ],
      VendorPrice(id: 'x', vendorId: 'v1', startsOn: first, pricePaise: 8000),
      for (var d = 0; d < days; d += 60)
        for (var w = 1; w <= 7; w++)
          VendorPrice(
            id: 'm$d$w',
            vendorId: 'v1',
            mealId: 'm1',
            weekday: w,
            startsOn: first.plusDays(d),
            pricePaise: 7000 + w,
            dish: 'x',
          ),
    ];
    final entries = [
      for (var v = 0; v < 4; v++)
        for (var d = 7; d < days; d += v == 1 ? 7 : 15)
          VendorEntry(
            id: '$v/$d',
            vendorId: 'v$v',
            kind: EntryKind.payment,
            amountPaise: v == 1 ? 50000 : 100000,
            date: first.plusDays(d),
          ),
    ];
    final terms = [
      for (var v = 0; v < 4; v++)
        PaymentTerms(
          vendorId: 'v$v',
          countFrom: first,
          billFrom: first.monthAfter(0),
          fixedFrom: now,
          cycle: v == 1 ? BillCycle.weekly : BillCycle.monthly,
        ),
    ];
    List<Object> accounts(PriceList list) => [
      for (final t in terms)
        Ledger(
          terms: t,
          entries: entries,
          marks: marks,
          prices: list,
          today: now,
        ).account,
    ];
    final a = accounts(PriceList(prices)), b = accounts(FastPriceList(prices));
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) throw StateError('differs');
    }
    print('$name, ${marks.length} marks, ${prices.length} prices');
    print(
      '  accounts now          ${bench(() => accounts(PriceList(prices)))}',
    );
    print(
      '  accounts, sorted list ${bench(() => accounts(FastPriceList(prices)))}',
    );
    print(
      '  bills now             ${bench(() => Ledger(terms: terms[1], entries: entries, marks: marks, prices: PriceList(prices), today: now).bills)}',
    );
    print(
      '  bills, sorted list    ${bench(() => Ledger(terms: terms[1], entries: entries, marks: marks, prices: FastPriceList(prices), today: now).bills)}',
    );
    final dates = [for (final mark in marks) mark.date.isoDate];
    print(
      '  parsing dates now     ${bench(() {
        for (final d in dates) parseIsoDate(d);
      })}',
    );
    print(
      '  dates by their parts  ${bench(() {
        for (final d in dates) DateTime.utc(int.parse(d.substring(0, 4)), int.parse(d.substring(5, 7)), int.parse(d.substring(8, 10)));
      })}',
    );
  }
}
