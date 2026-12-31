// ignore_for_file: type=lint
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqlite3/sqlite3.dart' as raw;

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/services/preferences/app_preferences.dart';
import 'package:meal_mark/features/meals/data/datasources/guest_meals_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/holiday_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/mark_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/price_local_datasource.dart';
import 'package:meal_mark/features/payments/data/datasources/payment_local_datasource.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_account_local_datasource.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_rows_local_datasource.dart';

import 'perf.dart';

void main() {
  test('queries', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = AppPreferences(await SharedPreferences.getInstance());
    final today = DateTime.now().dateOnly;
    final first = {
      for (final e in sizes.entries) e.key: today.plusDays(-e.value + 1),
    };

    Map<String, Future<void> Function()> queries(AppDatabase db, String size) {
      final marks = MarkLocalDataSource(db);
      final meals = MealLocalDataSource(db);
      final payments = PaymentLocalDataSource(db);
      final lastMonth = today.monthAfter(-1).wholeMonth;
      return {
        'marks of a month': () => marks
            .watchMarks(owner, from: lastMonth.from, to: lastMonth.to)
            .first,
        'marks since countFrom (accounts)': () =>
            marks.watchMarks(owner, from: first[size]!, to: today).first,
        'unconfirmed marks': () => marks.watchUnconfirmed(owner).first,
        'history of a day': () =>
            marks.watchHistory(owner, today.plusDays(-3)).first,
        'meals': () => meals.watchMeals(owner).first,
        'vendors': () => meals.watchVendors(owner).first,
        'prices': () => PriceLocalDataSource(db).watchPrices(owner).first,
        'terms': () => payments.watchTerms(owner).first,
        'entries': () => payments.watchEntries(owner).first,
        'days off': () => HolidayLocalDataSource(db).watchRules(owner).first,
        'has guest meals': () =>
            GuestMealsLocalDataSource(db).watchHasMeals('guest').first,
        'sync status': () => SyncAccountLocalDataSource(
          db,
          preferences,
        ).watchStatus(owner).first,
        'sync: next changes (20)': () =>
            SyncRowsLocalDataSource(db).nextChanges(owner, 200),
        'sync: retry refused': () =>
            SyncRowsLocalDataSource(db).retryRefused(owner),
        'sync: unsent automatic marks': () =>
            marks.getUnsentAutomaticMarks(owner),
      };
    }

    final printed = <String>{};
    for (final size in sizes.keys) {
      final log = Log();
      final file = copyOf(size, 'b');
      final db = openLikeApp(file, log);
      await db.customSelect('SELECT 1').get();
      final all = queries(db, size);
      final sqlOf = <String, List<Statement>>{};
      print('\n== $size');
      for (final MapEntry(key: name, value: run) in all.entries) {
        log.statements.clear();
        await run();
        sqlOf[name] = [...log.statements];
      }
      final times = {for (final name in all.keys) name: Times()};
      for (var i = 0; i < 45; i++) {
        for (final MapEntry(key: name, value: run) in all.entries) {
          // Lets the closed stream go, so that it is not cached.
          await Future<void>.delayed(Duration.zero);
          if (i < 15)
            await run();
          else
            await times[name]!.measure(run);
        }
      }
      final direct = raw.sqlite3.open(file.path);
      for (final name in all.keys) {
        final main = sqlOf[name]!
            .where(
              (s) => !s.sql.startsWith('BEGIN') && !s.sql.startsWith('COMMIT'),
            )
            .toList();
        final sql = main.first;
        final only = Times();
        final statement = direct.prepare(sql.sql);
        for (var i = 0; i < 40; i++) {
          if (i < 10)
            statement.select(sql.args);
          else
            only.measureSync(() => statement.select(sql.args));
        }
        statement.close();
        print(
          '${name.padRight(34)} rows ${'${sql.rows}'.padLeft(5)} stmts ${'${main.length}'.padLeft(3)}  total ${times[name]!.summary.padRight(46)} sqlite ${only.summary}',
        );
        if (size == '3 years' && printed.add(name)) {
          for (final row in direct.select(
            'EXPLAIN QUERY PLAN ${sql.sql}',
            sql.args,
          )) {
            print('      ${row['detail']}');
          }
        }
      }
      direct.close();
      await db.close();
    }
  }, timeout: const Timeout(Duration(minutes: 3)));
}
