// ignore_for_file: type=lint
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';

const owner = '1';
const outDir =
    'C:/Users/santa/AppData/Local/Temp/claude/s/353395644523/scratchpad/perf';

String idOf(String name) => const Uuid().v5(Namespace.url.value, name);

const sizes = {'1 month': 30, '1 year': 365, '3 years': 1095};
String fileOf(String size) => '$outDir/${size.replaceAll(' ', '_')}.sqlite';

/// A copy to work on.
File copyOf(String size, [String tag = 'work']) {
  final to = File('$outDir/${size.replaceAll(' ', '_')}_$tag.sqlite');
  for (final suffix in ['', '-wal', '-shm']) {
    final old = File('${to.path}$suffix');
    if (old.existsSync()) old.deleteSync();
  }
  return File(fileOf(size)).copySync(to.path);
}

void busy(dynamic database) => database.execute('PRAGMA busy_timeout = 10000');

/// As the app opens it: SQLite in another isolate.
AppDatabase openLikeApp(File file, [QueryInterceptor? interceptor]) {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final connection = NativeDatabase.createInBackground(file, setup: busy);
  return AppDatabase(
    interceptor == null ? connection : connection.interceptWith(interceptor),
  );
}

/// Fills [db] with [days] days until today.
Future<void> seed(
  AppDatabase db,
  int days, {
  bool syncs = true,
  int meals = 5,
}) async {
  final random = Random(7);
  final now = DateTime.now();
  final today = now.dateOnly;
  final first = today.plusDays(-days + 1);
  int secs(DateTime at) => at.millisecondsSinceEpoch ~/ 1000;
  final vendors = [for (var i = 0; i < 5; i++) idOf('v$i')];
  final mealIds = [for (var i = 0; i < 6; i++) idOf('m$i')];
  const icons = ['breakfast', 'lunch', 'snacks', 'dinner', 'drink', 'fruit'];
  const minutes = [480, 780, 1020, 1200, 1290, 660];
  const vendorOf = [0, 1, 0, 2, 3, 4];

  await db.batch((b) {
    void run(String sql, [List<Object?> args = const []]) =>
        b.customStatement(sql, args);
    run('INSERT INTO profiles (id, email, display_name) VALUES (?, ?, ?)', [
      owner,
      'a@b.c',
      'Asha',
    ]);
    if (syncs) {
      run(
        'INSERT INTO sync_accounts (owner_id, is_on, frequency, revision, synced_at) VALUES (?, 1, ?, 0, ?)',
        [owner, 'everyChange', secs(now)],
      );
    }
    for (var i = 0; i < 5; i++) {
      run(
        'INSERT INTO vendors (id, owner_id, name, color, icon, is_archived) VALUES (?,?,?,?,?,?)',
        [
          vendors[i],
          owner,
          [
            'Sharma Tiffins',
            'Office Canteen',
            'Green Mess',
            'Cafe Corner',
            'Old Kitchen',
          ][i],
          ['teal', 'orange', 'green', 'blue', 'pink'][i],
          'tiffin',
          i == 4 ? 1 : 0,
        ],
      );
    }
    for (var i = 0; i < 6; i++) {
      run(
        'INSERT INTO meals (id, owner_id, name, icon, position, half_plates, starts_on, is_blank_not_taken, auto_from, auto_delay, notifies_when_marked, is_archived) '
        'VALUES (?,?,?,?,?,2,?,1,?,30,1,?)',
        [
          mealIds[i],
          owner,
          icons[i],
          icons[i],
          i,
          first.isoDate,
          secs(DateTime(today.year, today.month, today.day)),
          i == 5 ? 1 : 0,
        ],
      );
      for (var w = 1; w <= 7; w++) {
        run(
          'INSERT INTO meal_days (meal_id, weekday, vendor_id, minute, is_off) VALUES (?,?,?,?,?)',
          [
            mealIds[i],
            w,
            vendors[vendorOf[i]],
            minutes[i],
            i == 3 && w == 7 ? 1 : 0,
          ],
        );
      }
    }
    for (var i = 0; i < 4; i++) {
      run(
        'INSERT INTO payment_terms (vendor_id, charging, fixed_paise, pays_in_advance, cycle, bill_from, cycle_days, count_from, fixed_from) VALUES (?,?,?,?,?,?,15,?,?)',
        [
          vendors[i],
          i == 2 ? 'fixed' : 'perPlate',
          i == 2 ? 300000 : null,
          0,
          i == 1 ? 'weekly' : 'monthly',
          first.monthAfter(0).isoDate,
          first.isoDate,
          today.monthAfter(0).isoDate,
        ],
      );
    }
    var n = 0;
    void price(
      int v,
      int? m,
      int? weekday,
      DateTime from,
      int paise,
      String? dish,
    ) => run(
      'INSERT INTO vendor_prices (id, vendor_id, meal_id, weekday, starts_on, price_paise, dish) VALUES (?,?,?,?,?,?,?)',
      [
        idOf('p${n++}'),
        vendors[v],
        m == null ? null : mealIds[m],
        weekday,
        from.isoDate,
        paise,
        dish,
      ],
    );
    void entry(int v, String kind, DateTime at, int paise) => run(
      'INSERT INTO vendor_entries (id, vendor_id, kind, amount_paise, date) VALUES (?,?,?,?,?)',
      [idOf('e${n++}'), vendors[v], kind, paise, at.isoDate],
    );
    for (var d = 0; d < days; d += 120) {
      price(0, null, null, first.plusDays(d), 6000 + d, null);
      price(0, 2, null, first.plusDays(d), 3000 + d, null);
      price(3, null, null, first.plusDays(d), 2000 + d, null);
    }
    price(1, null, null, first, 8000, null);
    for (var d = 0; d < days; d += 60) {
      for (var w = 1; w <= 7; w++) {
        price(1, 1, w, first.plusDays(d), 7000 + w * 100 + d, 'Dish $w of $d');
      }
    }
    for (var d = 14; d < days; d += 15) {
      entry(0, 'payment', first.plusDays(d), 130000);
      entry(3, 'payment', first.plusDays(d), 28000);
    }
    for (var d = 6; d < days; d += 7)
      entry(1, 'payment', first.plusDays(d), 50000);
    for (var d = 20; d < days; d += 30) {
      entry(2, 'fixed', first.plusDays(d), 300000);
      entry(2, 'payment', first.plusDays(d), 300000);
      entry(0, 'charge', first.plusDays(d), 5000);
      entry(1, 'discount', first.plusDays(d), 2000);
    }
    run(
      'INSERT INTO holiday_rules (id, owner_id, vendor_id, dates) VALUES (?,?,?,?)',
      [
        idOf('h${n++}'),
        owner,
        vendors[1],
        jsonEncode({
          'weekday': 6,
          'weeks': [2, 4],
          'runtimeType': 'monthly',
        }),
      ],
    );
    for (var d = 30; d < days; d += 60) {
      run('INSERT INTO holiday_rules (id, owner_id, dates) VALUES (?,?,?)', [
        idOf('h${n++}'),
        owner,
        jsonEncode({
          'from': first.plusDays(d).toIso8601String(),
          'to': first.plusDays(d + 2).toIso8601String(),
          'runtimeType': 'range',
        }),
      ]);
    }
    for (var d = 0; d < days - 1; d++) {
      final date = first.plusDays(d);
      for (var i = 0; i < meals + 1; i++) {
        // The archived one was taken in the first third.
        if (i == 5 && d > days / 3) continue;
        if (i == 3 && date.weekday == 7) continue;
        if (d % 60 >= 30 && d % 60 <= 32 && d >= 30) continue;
        final roll = random.nextDouble();
        final auto = roll < 0.75;
        final status = roll > 0.92 ? 'skipped' : 'eaten';
        final vendor = vendors[vendorOf[i]];
        void history(String id, String status, bool auto, int hour) => run(
          'INSERT INTO mark_history (id, meal_id, date, changed_at, status, vendor_id, half_plates, minute, is_automatic) VALUES (?,?,?,?,?,?,2,?,?)',
          [
            id,
            mealIds[i],
            date.isoDate,
            secs(DateTime(date.year, date.month, date.day, hour)),
            status,
            vendor,
            minutes[i],
            auto ? 1 : 0,
          ],
        );
        history(idOf('${mealIds[i]}/${date.isoDate}'), 'eaten', true, 14);
        if (!auto) history(idOf('c$d/$i'), status, false, 21);
        if (roll > 0.97) history(idOf('cc$d/$i'), status, false, 22);
        run(
          'INSERT INTO meal_marks (meal_id, date, status, vendor_id, half_plates, minute, is_automatic, price_paise) VALUES (?,?,?,?,?,?,?,?)',
          [
            mealIds[i],
            date.isoDate,
            status,
            vendor,
            roll > 0.88 ? 4 : 2,
            minutes[i],
            auto ? 1 : 0,
            roll > 0.9 && roll < 0.92 ? 9000 : null,
          ],
        );
      }
    }
    if (syncs) {
      run('UPDATE sync_rows SET revision = rowid');
      run(
        'UPDATE sync_accounts SET revision = (SELECT max(revision) FROM sync_rows)',
      );
      // The last ones still wait.
      run(
        'UPDATE sync_rows SET change_number = NULL WHERE change_number <= (SELECT max(change_number) - 20 FROM sync_rows)',
      );
    }
  });
  await db
      .into(db.profilePictures)
      .insert(
        ProfilePicturesCompanion.insert(
          ownerId: owner,
          bytes: Value(
            Uint8List.fromList([
              for (var i = 0; i < 40000; i++) random.nextInt(256),
            ]),
          ),
          isUnsent: false,
          version: const Value('1'),
        ),
      );
}

/// Milliseconds.
class Times {
  final all = <double>[];

  Future<T> measure<T>(Future<T> Function() action) async {
    final watch = Stopwatch()..start();
    final result = await action();
    all.add(watch.elapsedMicroseconds / 1000);
    return result;
  }

  T measureSync<T>(T Function() action) {
    final watch = Stopwatch()..start();
    final result = action();
    all.add(watch.elapsedMicroseconds / 1000);
    return result;
  }

  String get summary {
    final sorted = [...all]..sort();
    String f(double v) => v.toStringAsFixed(v < 10 ? 2 : 1);
    return 'median ${f(sorted[sorted.length ~/ 2])}  worst ${f(sorted.last)}  (n=${sorted.length})';
  }
}

/// The longest time this isolate was busy without a pause.
class Blocked {
  Blocked() {
    _tick();
  }
  final _watch = Stopwatch()..start();
  var _last = 0;
  var longest = 0;
  var over16 = 0;
  var _stopped = false;

  void _tick() {
    if (_stopped) return;
    final now = _watch.elapsedMicroseconds;
    final gap = now - _last;
    if (gap > longest) longest = gap;
    if (gap > 16000) over16++;
    _last = now;
    Timer.run(_tick);
  }

  /// In milliseconds.
  double stop() {
    _tick();
    _stopped = true;
    return longest / 1000;
  }
}

class Statement {
  Statement(this.sql, this.args, this.ms, this.rows);
  final String sql;
  final List<Object?> args;
  final double ms;
  final int rows;
}

/// Notes each statement.
class Log extends QueryInterceptor {
  final statements = <Statement>[];
  var isOn = true;

  Future<T> _note<T>(
    String sql,
    List<Object?> args,
    Future<T> Function() run,
  ) async {
    final watch = Stopwatch()..start();
    final result = await run();
    if (isOn) {
      statements.add(
        Statement(
          sql,
          args,
          watch.elapsedMicroseconds / 1000,
          result is List ? result.length : -1,
        ),
      );
    }
    return result;
  }

  @override
  Future<List<Map<String, Object?>>> runSelect(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) => _note(statement, args, () => executor.runSelect(statement, args));
  @override
  Future<int> runUpdate(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) => _note(statement, args, () => executor.runUpdate(statement, args));
  @override
  Future<int> runInsert(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) => _note(statement, args, () => executor.runInsert(statement, args));
  @override
  Future<int> runDelete(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) => _note(statement, args, () => executor.runDelete(statement, args));
  @override
  Future<void> runCustom(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) => _note(statement, args, () => executor.runCustom(statement, args));
  @override
  Future<void> runBatched(
    QueryExecutor executor,
    BatchedStatements statements,
  ) => _note(
    'BATCH ${statements.arguments.length} x ${statements.statements.length}',
    const [],
    () => executor.runBatched(statements),
  );
}

String short(String sql, [int length = 150]) {
  final one = sql.replaceAll(RegExp(r'\s+'), ' ').replaceAll('"', '');
  return one.length > length ? '${one.substring(0, length)}…' : one;
}
