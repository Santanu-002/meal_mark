import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/services/database/sync_queue_db_service.dart';
import 'package:meal_mark/core/database/sync/sync_table.dart';

/// Tables that stay on the phone. The profile and its picture have their own
/// sync.
const _onlyOnPhone = {
  'profiles',
  'profile_pictures',
  'sync_accounts',
  'sync_rows',
  'sync_runs',
};

/// One row for each synced table, with its key, and a change to it.
const _rows = {
  'vendors': (
    "INSERT INTO vendors (id, owner_id, name, color, icon) VALUES ('v2', 'asha', 'Sharma', 'red', 'home')",
    'v2',
    "UPDATE vendors SET name = 'Verma' WHERE id = 'v2'",
  ),
  'meals': (
    'INSERT INTO meals (id, owner_id, name, icon, position, half_plates, starts_on, is_blank_not_taken) '
        "VALUES ('m2', 'asha', 'Tea', 'tea', 1, 2, '2027-01-01', 0)",
    'm2',
    "UPDATE meals SET name = 'Coffee' WHERE id = 'm2'",
  ),
  'meal_days': (
    "INSERT INTO meal_days (meal_id, weekday, is_off) VALUES ('m', 1, 0)",
    'm|1',
    'UPDATE meal_days SET is_off = 1',
  ),
  'meal_marks': (
    "INSERT INTO meal_marks (meal_id, date, status, half_plates) VALUES ('m', '2027-01-12', 'eaten', 2)",
    'm|2027-01-12',
    "UPDATE meal_marks SET status = 'skipped'",
  ),
  'mark_history': (
    'INSERT INTO mark_history (id, meal_id, date, changed_at, status, half_plates) '
        "VALUES ('h', 'm', '2027-01-12', 1, 'eaten', 2)",
    'h',
    "UPDATE mark_history SET note = 'Away'",
  ),
  'holiday_rules': (
    "INSERT INTO holiday_rules (id, owner_id, dates) VALUES ('r', 'asha', '{}')",
    'r',
    'UPDATE holiday_rules SET minute = 600',
  ),
  'vendor_prices': (
    "INSERT INTO vendor_prices (id, vendor_id, starts_on, price_paise) VALUES ('p', 'v', '2027-01-01', 8000)",
    'p',
    'UPDATE vendor_prices SET price_paise = 9000',
  ),
  'payment_terms': (
    'INSERT INTO payment_terms (vendor_id, charging, pays_in_advance, cycle, bill_from, cycle_days, count_from, fixed_from) '
        "VALUES ('v', 'perPlate', 0, 'monthly', '2027-01-01', 15, '2027-01-01', '2027-01-01')",
    'v',
    "UPDATE payment_terms SET cycle = 'weekly'",
  ),
  'past_bill_plans': (
    'INSERT INTO past_bill_plans (vendor_id, until, cycle, bill_from, cycle_days) '
        "VALUES ('v', '2027-01-31', 'monthly', '2027-01-01', 15)",
    'v|2027-01-31',
    "UPDATE past_bill_plans SET cycle = 'weekly'",
  ),
  'vendor_entries': (
    "INSERT INTO vendor_entries (id, vendor_id, kind, amount_paise, date) VALUES ('e', 'v', 'payment', 100, '2027-01-01')",
    'e',
    'UPDATE vendor_entries SET amount_paise = 200',
  ),
};

void main() {
  late AppDatabase database;

  Future<void> run(String sql) => database.customStatement(sql);

  Future<List<SyncRow>> queue() =>
      (database.select(database.syncRows)
            ..where((row) => row.changeNumber.isNotNull())
            ..orderBy([(row) => OrderingTerm.asc(row.changeNumber)]))
          .get();

  /// As if the server had taken everything.
  Future<void> send() =>
      run('UPDATE sync_rows SET change_number = NULL, revision = 7');

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    for (final owner in ['asha', 'guest']) {
      final suffix = owner == 'asha' ? '' : '-guest';
      await run(
        'INSERT INTO vendors (id, owner_id, name, color, icon) '
        "VALUES ('v$suffix', '$owner', 'Sharma', 'red', 'home')",
      );
      await run(
        'INSERT INTO meals (id, owner_id, name, icon, position, half_plates, '
        'starts_on, is_blank_not_taken, auto_from) '
        "VALUES ('m$suffix', '$owner', 'Lunch', 'lunch', 0, 2, '2027-01-01', 0, 100)",
      );
    }
    await run(
      "INSERT INTO sync_accounts (owner_id, is_on, frequency) VALUES ('asha', 1, 'always')",
    );
  });

  test('every table is synced, or known to stay on the phone', () {
    final synced = database.syncTables.map((table) => table.kind).toSet();

    expect(synced.intersection(_onlyOnPhone), isEmpty);
    expect(
      {...synced, ..._onlyOnPhone},
      {for (final table in database.allTables) table.actualTableName},
    );
    expect(_rows.keys, synced);
  });

  test('a row is always sent after the ones it refers to', () {
    final sent = <String>{};
    for (final table in database.syncTables) {
      for (final column in table.table.$columns) {
        final parent = RegExp(r'REFERENCES (\w+)')
            .firstMatch(column.$customConstraints ?? '')
            ?.group(1);
        if (parent != null) expect(sent, contains(parent));
      }
      if (table.owner != SyncOwner.row) {
        expect(sent, contains('${table.owner.name}s'));
      }
      sent.add(table.kind);
    }
  });

  for (final MapEntry(key: kind, value: (insert, key, update))
      in _rows.entries) {
    test('$kind: adding, changing and deleting a row is queued', () async {
      for (final statement in [
        insert,
        update,
        'DELETE FROM $kind WHERE ${_whereKey(kind, key)}',
      ]) {
        await run(statement);

        final row = (await queue()).single;
        expect((row.kind, row.key, row.ownerId), (kind, key, 'asha'));
        expect(row.isAutomatic, isFalse);
        final age = DateTime.now().millisecondsSinceEpoch - row.changedAt;
        expect(age, inInclusiveRange(0, 60 * 1000));
        await send();
      }
    });
  }

  test('several changes of a row are one, at the end of the queue', () async {
    await run("UPDATE meals SET name = 'Dinner' WHERE id = 'm'");
    await run("UPDATE vendors SET name = 'Verma' WHERE id = 'v'");
    await run("UPDATE meals SET name = 'Supper' WHERE id = 'm'");

    expect((await queue()).map((row) => row.key), ['v', 'm']);
  });

  test('saving a row as it was sends nothing', () async {
    await run("UPDATE meals SET name = 'Lunch' WHERE id = 'm'");

    expect(await queue(), isEmpty);
  });

  test('a row and its place in the queue are saved together', () async {
    await expectLater(
      database.transaction(() async {
        await run("UPDATE meals SET name = 'Dinner' WHERE id = 'm'");
        throw StateError('failed');
      }),
      throwsStateError,
    );

    expect(await queue(), isEmpty);
  });

  test('nothing is noted for someone who does not sync', () async {
    await run("UPDATE meals SET name = 'Dinner' WHERE id = 'm-guest'");
    await run(
      "INSERT INTO meal_days (meal_id, weekday, is_off) VALUES ('m-guest', 1, 0)",
    );

    expect(await queue(), isEmpty);
  });

  group('knows what the app did itself, such as', () {
    Future<bool> isAutomatic() async => (await queue()).single.isAutomatic;

    test('marking a meal', () async {
      await run(
        'INSERT INTO meal_marks (meal_id, date, status, half_plates, is_automatic) '
        "VALUES ('m', '2027-01-12', 'eaten', 2, 1)",
      );
      expect(await isAutomatic(), isTrue);

      await run("UPDATE meal_marks SET status = 'skipped', is_automatic = 0");
      expect(await isAutomatic(), isFalse);
    });

    test('moving on where marking starts, but not turning it off', () async {
      await run("UPDATE meals SET auto_from = 200 WHERE id = 'm'");
      expect(await isAutomatic(), isTrue);

      await run("UPDATE meals SET auto_from = NULL WHERE id = 'm'");
      expect(await isAutomatic(), isFalse);
    });

    test('charging a fixed amount, until the user changes it', () async {
      await run(
        'INSERT INTO vendor_entries (id, vendor_id, kind, amount_paise, date) '
        "VALUES ('e', 'v', 'fixed', 100, '2027-01-01')",
      );
      expect(await isAutomatic(), isTrue);

      await run('UPDATE vendor_entries SET amount_paise = 50');
      expect(await isAutomatic(), isFalse);
    });

    test('but never hides a change by the user that waits', () async {
      await run("UPDATE meals SET name = 'Dinner' WHERE id = 'm'");
      await run("UPDATE meals SET auto_from = 200 WHERE id = 'm'");

      expect(await isAutomatic(), isFalse);
    });
  });

  test('queues what one owner had before, and keeps what is known', () async {
    for (final (insert, _, _) in _rows.values) {
      await run(insert);
    }
    await send();
    await run("DELETE FROM sync_rows WHERE key != 'h'");

    await SyncQueueDbService(database).queueUnknown('asha');
    await SyncQueueDbService(database).queueUnknown('guest');

    final rows = await queue();
    expect(
      rows.map((row) => row.kind).toSet(),
      {..._rows.keys}..remove('mark_history'),
    );
    expect(rows.map((row) => row.key), isNot(contains('m-guest')));
    expect(rows, hasLength(_rows.length + 1));
    expect(rows.map((row) => row.revision).toSet(), {0});
    expect(rows.map((row) => row.changeNumber).toSet(), hasLength(rows.length));
  });
}

String _whereKey(String kind, String key) => switch (kind) {
  'vendors' || 'meals' => "id = '$key'",
  _ => '1',
};
