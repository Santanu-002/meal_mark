// ignore_for_file: type=lint
import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/app/bootstrap/app_bootstrap.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_di_providers.dart';

import 'perf.dart';
import 'perf_app.dart';

const indexes = [
  'CREATE INDEX IF NOT EXISTS p1 ON sync_rows (owner_id, change_number) WHERE change_number IS NOT NULL',
  'CREATE INDEX IF NOT EXISTS p2 ON sync_rows (error) WHERE error IS NOT NULL',
];

void main() {
  for (final size in ['1 year', '3 years']) {
    test('sync $size', () async {
      final source = openLikeApp(copyOf(size, 'i0'));
      final full = PerfServer();
      await full.fill(source);
      await source.close();
      print('\n== $size: ${full.rows.length} rows on the server');

      final down = Times(), downBlock = Times(), json = Times();
      var statements = 0;
      for (var i = 0; i < 6; i++) {
        final file = File('$outDir/new_phone.sqlite');
        for (final s in ['', '-wal', '-shm']) {
          if (File('${file.path}$s').existsSync())
            File('${file.path}$s').deleteSync();
        }
        final log = Log();
        final db = openLikeApp(file, log);
        final server = PerfServer()
          ..rows = full.rows
          ..revision = full.revision;
        final container = await PerfApp(db, server: server).container();
        await db.customSelect('SELECT 1').get();
        container.read(sharedForPerf).remove('account_opened_$owner');
        log.statements.clear();
        final blocked = Blocked();
        final watch = Stopwatch()..start();
        final result = await container
            .read(syncRepositoryProvider)
            .openAccount(owner, cancelled: Completer<void>().future);
        final ms = watch.elapsedMicroseconds / 1000;
        final b = blocked.stop();
        expect(result.getOrElse((f) => throw f), isTrue);
        if (i >= 2) {
          down.all.add(ms - server.json.elapsedMicroseconds / 1000);
          json.all.add(server.json.elapsedMicroseconds / 1000);
          downBlock.all.add(b);
        }
        statements = log.statements.length;
        container.dispose();
        await db.close();
      }
      print(
        'first download  ${down.summary}   (JSON apart ${json.summary})\n   UI block ${downBlock.summary}  statements $statements',
      );

      for (final indexed in [false, true]) {
        final up = Times(), upBlock = Times();
        var pushes = 0, count = 0, big = 0.0, status = 0.0, reads = 0;
        for (var i = 0; i < 4; i++) {
          final log = Log();
          final db = openLikeApp(copyOf(size, 'i'), log);
          final server = PerfServer()..exists = false;
          final container = await PerfApp(db, server: server).container();
          await AppBootstrap.loadFirstScreen(container);
          if (indexed) for (final sql in indexes) await db.customStatement(sql);
          log.statements.clear();
          final blocked = Blocked();
          final watch = Stopwatch()..start();
          final result = await container
              .read(syncRepositoryProvider)
              .sync(
                owner,
                SyncCause.byHand,
                askedAt: DateTime.now(),
                attempt: 1,
                cancelled: Completer<void>().future,
              );
          final ms = watch.elapsedMicroseconds / 1000;
          final b = blocked.stop();
          result.getOrElse((f) => throw f);
          if (i >= 1) {
            up.all.add(ms - server.json.elapsedMicroseconds / 1000);
            upBlock.all.add(b);
          }
          pushes = server.requests.where((r) => r == 'push').length;
          count = log.statements.length;
          bool has(Statement s, String part) => s.sql.contains(part);
          big = log.statements
              .where((s) => has(s, 'ORDER BY CASE'))
              .fold(0.0, (a, s) => a + s.ms);
          status = log.statements
              .where((s) => has(s, 'AS waiting'))
              .fold(0.0, (a, s) => a + s.ms);
          reads = log.statements
              .where(
                (s) =>
                    has(s, 'WHERE id = ?') ||
                    has(s, 'WHERE meal_id = ? AND date = ?') ||
                    has(s, 'vendor_id = ?'),
              )
              .length;
          await Future<void>.delayed(const Duration(milliseconds: 100));
          container.dispose();
          await db.close();
        }
        print(
          'first upload${indexed ? ' with indexes' : ''}, home open  ${up.summary}\n   UI block ${upBlock.summary}  pushes $pushes  statements $count (single rows $reads)  queue query ${big.toStringAsFixed(0)} ms, status ${status.toStringAsFixed(0)} ms',
        );
      }
    }, timeout: const Timeout(Duration(minutes: 3)));
  }
}
