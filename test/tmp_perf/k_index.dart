// ignore_for_file: type=lint
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';

import 'perf.dart';

void main() {
  test('indexes', () {
    final db = sqlite3.open(copyOf('3 years', 'k').path);
    final keys = [
      for (final row in db.select(
        'SELECT key FROM sync_rows ORDER BY rowid DESC LIMIT 200',
      ))
        row['key'],
    ];
    final first = DateTime.now().dateOnly.plusDays(-1094).isoDate;
    const kinds = [
      'vendors',
      'meals',
      'meal_days',
      'meal_marks',
      'mark_history',
      'holiday_rules',
      'vendor_prices',
      'payment_terms',
      'past_bill_plans',
      'vendor_entries',
    ];
    final queue =
        'SELECT * FROM sync_rows WHERE owner_id = ? AND change_number IS NOT NULL AND error IS NULL ORDER BY CASE kind ${[for (final (i, k) in kinds.indexed) "WHEN '$k' THEN $i"].join(' ')} END, change_number LIMIT 200';
    final queries = <String, (String, List<Object?>)>{
      'sync status': (
        'SELECT a.*, count(r.change_number) AS waiting, count(r.error) AS refused FROM sync_accounts a LEFT JOIN sync_rows r ON r.owner_id = a.owner_id AND r.change_number IS NOT NULL WHERE a.owner_id = ?1 GROUP BY a.owner_id',
        [owner],
      ),
      'queue, 20 waiting': (queue, [owner]),
      'retry refused': (
        'UPDATE sync_rows SET error = NULL WHERE owner_id = ? AND error IS NOT NULL',
        [owner],
      ),
      'known, 200 keys': (
        'SELECT * FROM sync_rows WHERE owner_id = ? AND key IN (${List.filled(200, '?').join(',')})',
        [owner, ...keys],
      ),
      'unconfirmed': (
        "SELECT m.* FROM meal_marks m INNER JOIN meals ON meals.id = m.meal_id WHERE meals.owner_id = ? AND m.status = 'unconfirmed' ORDER BY m.date",
        [owner],
      ),
      'marks since countFrom': (
        'SELECT m.* FROM meal_marks m INNER JOIN meals ON meals.id = m.meal_id WHERE meals.owner_id = ? AND m.date BETWEEN ? AND ? ORDER BY m.date',
        [owner, first, '2099-01-01'],
      ),
    };
    void round(String title) {
      print('\n$title');
      queries.forEach((name, query) {
        final times = Times();
        final statement = db.prepare(query.$1);
        for (var i = 0; i < 60; i++) {
          (i < 20 ? Times() : times).measureSync(
            () => statement.select(query.$2),
          );
        }
        statement.close();
        print(
          '  ${name.padRight(24)} ${times.summary}   ${db.select('EXPLAIN QUERY PLAN ${query.$1}', query.$2).map((r) => r['detail']).join(' | ')}',
        );
      });
      final writes = Times();
      for (var i = 0; i < 30; i++) {
        (i < 10 ? Times() : writes).measureSync(() {
          db.execute('BEGIN');
          for (var n = 0; n < 200; n++)
            db.execute(
              'UPDATE sync_rows SET change_number = ? WHERE kind = ? AND key = ?',
              [i * 200 + n + 90000, 'mark_history', keys[n]],
            );
          db.execute('ROLLBACK');
        });
      }
      print('  ${'200 writes to the queue'.padRight(24)} ${writes.summary}');
    }

    round('now');
    db.execute(
      'CREATE INDEX p1 ON sync_rows (owner_id, change_number) WHERE change_number IS NOT NULL',
    );
    db.execute('CREATE INDEX p2 ON sync_rows (error) WHERE error IS NOT NULL');
    db.execute(
      "CREATE INDEX p3 ON meal_marks (status) WHERE status = 'unconfirmed'",
    );
    round('with partial indexes');
    db.execute('DROP INDEX p1');
    db.execute('DROP INDEX p2');
    db.execute('DROP INDEX p3');
    db.execute('ANALYZE');
    round('with ANALYZE alone');
    db.close();
  });
}
