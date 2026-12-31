// ignore_for_file: type=lint
import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/app/bootstrap/app_bootstrap.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/data/datasources/holiday_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/mark_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_local_datasource.dart';
import 'package:meal_mark/features/meals/data/repositories/mark_repository_impl.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';

import 'perf.dart';
import 'perf_app.dart';

void main() {
  test('catch up', () async {
    final today = DateTime.now().dateOnly;
    for (final size in ['1 year', '3 years']) {
      print('\n== $size');
      for (final (name, away) in [
        ('1 day', 1),
        ('1 week', 7),
        ('3 months', 90),
      ]) {
        final repository = Times(), block = Times(), whole = Times();
        var marked = 0, statements = 0, runs = 0;
        for (var i = 0; i < 9; i++) {
          final log = Log();
          final db = openLikeApp(copyOf(size, 'h'), log);
          final from = today.plusDays(-away);
          await db.customStatement('DELETE FROM meal_marks WHERE date >= ?', [
            from.isoDate,
          ]);
          await db.customStatement('DELETE FROM mark_history WHERE date >= ?', [
            from.isoDate,
          ]);
          await db.customStatement('UPDATE meals SET auto_from = ?', [
            DateTime(from.year, from.month, from.day).millisecondsSinceEpoch ~/
                1000,
          ]);
          if (i.isEven) {
            final marks = MarkRepositoryImpl(
              MarkLocalDataSource(db),
              MealLocalDataSource(db),
              HolidayLocalDataSource(db),
            );
            final blocked = Blocked();
            final t = i < 3 ? Times() : repository;
            final result = await t.measure(
              () => marks.catchUp(owner, DateTime.now()),
            );
            final b = blocked.stop();
            if (i >= 3) block.all.add(b);
            result.match((f) => throw f, (r) => marked = r.marks.length);
          } else {
            // With home open, until everything shows it.
            final app = PerfApp(db);
            final container = await app.container();
            await AppBootstrap.loadFirstScreen(container);
            log.statements.clear();
            final watch = Stopwatch()..start();
            container.listen(autoMarkProvider, (_, _) {});
            var count = -1, quiet = 0;
            var last = 0.0;
            while (quiet < 40) {
              if (log.statements.length != count) {
                count = log.statements.length;
                last = watch.elapsedMicroseconds / 1000;
                quiet = 0;
              } else {
                quiet++;
              }
              await Future<void>.delayed(const Duration(milliseconds: 1));
            }
            if (i >= 3) whole.all.add(last);
            statements = log.statements.length;
            runs = log.statements
                .where((s) => s.sql.startsWith('BATCH'))
                .length;
            container.dispose();
            await Future<void>.delayed(const Duration(milliseconds: 50));
          }
          await db.close();
        }
        print(
          '$name away: $marked marks  catchUp ${repository.summary}  UI block ${block.summary}',
        );
        print(
          '    with home open, until quiet ${whole.summary}  statements $statements, batches $runs',
        );
      }
    }
  }, timeout: const Timeout(Duration(minutes: 3)));
}
