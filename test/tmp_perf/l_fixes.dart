// ignore_for_file: type=lint
import 'dart:async';

import 'package:drift/drift.dart' hide isNull;
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/app/bootstrap/app_bootstrap.dart';
import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/extensions/stream_extensions.dart';
import 'package:meal_mark/features/meals/data/datasources/holiday_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/mark_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_local_datasource.dart';
import 'package:meal_mark/features/meals/data/repositories/mark_repository_impl.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';

import 'e_ledger.dart' show FastPriceList;
import 'perf.dart';
import 'perf_app.dart';

/// The same query and the same rows, read by hand.
class HandMarks extends MarkLocalDataSource {
  HandMarks(this.db, this.fastDates) : super(db);
  final AppDatabase db;
  final bool fastDates;

  DateTime _date(String d) => fastDates
      ? DateTime.utc(
          int.parse(d.substring(0, 4)),
          int.parse(d.substring(5, 7)),
          int.parse(d.substring(8, 10)),
        )
      : parseIsoDate(d);

  @override
  Stream<List<MealMark>> watchMarks(
    String ownerId, {
    required DateTime from,
    required DateTime to,
  }) => db
      .customSelect(
        'SELECT m.* FROM meal_marks m INNER JOIN meals ON meals.id = m.meal_id WHERE meals.owner_id = ? AND m.date BETWEEN ? AND ? ORDER BY m.date',
        variables: [
          Variable(ownerId),
          Variable(from.isoDate),
          Variable(to.isoDate),
        ],
        readsFrom: {db.mealMarks, db.meals},
      )
      .watch()
      .map(
        (rows) => [
          for (final row in rows)
            if (row.data case final data)
              MealMark(
                mealId: data['meal_id'] as String,
                date: _date(data['date'] as String),
                status: MarkStatus.values.byName(data['status'] as String),
                halfPlates: data['half_plates'] as int,
                vendorId: data['vendor_id'] as String?,
                minute: data['minute'] as int?,
                isAutomatic: data['is_automatic'] == 1,
                pricePaise: data['price_paise'] as int?,
                isCharged: data['is_charged'] == 1,
              ),
        ],
      )
      .distinctLists;
}

Override marksBy(bool fastDates) => markRepositoryProvider.overrideWith((ref) {
  final db = ref.watch(appDatabaseProvider);
  return MarkRepositoryImpl(
    HandMarks(db, fastDates),
    MealLocalDataSource(db),
    HolidayLocalDataSource(db),
  );
});
final sorted = priceListProvider.overrideWith(
  (ref) => FastPriceList(ref.watch(vendorPricesProvider).value ?? const []),
);

void main() {
  test('fixes', () async {
    final variants = <String, List<Override>>{
      'now': [],
      'sorted prices': [sorted],
      'rows by hand, same dates': [marksBy(false)],
      'rows by hand, fast dates': [marksBy(true)],
      'sorted prices + rows by hand, fast dates': [sorted, marksBy(true)],
    };
    for (final size in ['1 year', '3 years']) {
      print('\n== $size');
      for (final MapEntry(key: name, value: overrides) in variants.entries) {
        final open = Times(), block = Times(), quiet = Times();
        final openBlock = Times();
        for (var i = 0; i < 12; i++) {
          final db = openLikeApp(copyOf(size, 'l'));
          final container = await PerfApp(db).container(more: overrides);
          await db.customSelect('SELECT 1').get();
          final b = Blocked();
          await (i < 4 ? Times() : open).measure(
            () => AppBootstrap.loadFirstScreen(container),
          );
          final longest = b.stop();
          if (i >= 4) openBlock.all.add(longest);
          final meal = container.read(activeMealsProvider)[4];
          final today = container.read(todayProvider);
          for (var n = 0; n < 4; n++) {
            final before = container.read(accountsProvider);
            final blocked = Blocked();
            final watch = Stopwatch()..start();
            // Paid for by the plate, so that the accounts change too.
            final result = container.read(markRepositoryProvider).saveMarks([
              MealMark(
                mealId: meal.id,
                date: today.plusDays(-2),
                status: n.isEven ? MarkStatus.skipped : MarkStatus.eaten,
                halfPlates: 2 + n,
                vendorId: meal.days[0].vendorId,
              ),
            ]);
            await result;
            while (identical(container.read(accountsProvider), before)) {
              await Future<void>.delayed(Duration.zero);
              if (watch.elapsedMilliseconds > 2000) throw 'no change';
            }
            final ms = watch.elapsedMicroseconds / 1000;
            final longest = blocked.stop();
            if (i >= 4) {
              quiet.all.add(ms);
              block.all.add(longest);
            }
          }
          container.dispose();
          await Future<void>.delayed(const Duration(milliseconds: 20));
          await db.close();
        }
        print(
          '$name\n   first screen ${open.summary}  UI block ${openBlock.summary}\n   mark until accounts ${quiet.summary}  UI block ${block.summary}',
        );
      }
    }
  }, timeout: const Timeout(Duration(minutes: 3)));
}
