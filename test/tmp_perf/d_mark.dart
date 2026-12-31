// ignore_for_file: type=lint
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/app/bootstrap/app_bootstrap.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/home/presentation/providers/picture_sync_trigger.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

import 'perf.dart';
import 'perf_app.dart';

final class Updates extends ProviderObserver {
  final all = <String, int>{};
  @override
  void didUpdateProvider(
    ProviderObserverContext context,
    Object? previousValue,
    Object? newValue,
  ) {
    final name = '${context.provider}'.replaceAll(
      RegExp(r'#\w+|Instance of '),
      '',
    );
    all[name] = (all[name] ?? 0) + 1;
  }
}

void main() {
  for (final size in sizes.keys) {
    test('mark $size', () async {
      final log = Log();
      final updates = Updates();
      final db = openLikeApp(copyOf(size, 'd'), log);
      final server = PerfServer();
      await server.fill(db);
      final app = PerfApp(db, server: server);
      final container = await app.container(observers: [updates]);
      await AppBootstrap.loadFirstScreen(container);
      // As the root widget does.
      container
        ..listen(autoMarkProvider, (_, _) {})
        ..listen(syncWorkerProvider, (_, _) {})
        ..listen(syncJobProvider, (_, _) {})
        ..listen(pictureSyncTriggerProvider, (_, _) {})
        ..listen(markNoticeProvider, (_, _) {});

      /// Waits until nothing has run for a while. Returns when the last ended.
      Future<double> settle(Stopwatch watch) async {
        var count = -1;
        var last = 0.0;
        var quiet = 0;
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
        return last;
      }

      await settle(Stopwatch()..start());
      await Future<void>.delayed(const Duration(milliseconds: 500));

      final today = container.read(todayProvider);
      Future<void> scenario(
        String name,
        Future<void> Function(int i) action, {
        int runs = 24,
        int warm = 8,
        bool details = false,
      }) async {
        final until = Times(), done = Times(), block = Times();
        var statements = 0;
        for (var i = 0; i < runs; i++) {
          await settle(Stopwatch()..start());
          log.statements.clear();
          updates.all.clear();
          final blocked = Blocked();
          final watch = Stopwatch()..start();
          await action(i);
          final saved = watch.elapsedMicroseconds / 1000;
          final last = await settle(watch);
          final longest = blocked.stop();
          if (i < warm) continue;
          done.all.add(saved);
          until.all.add(last);
          block.all.add(longest);
          statements = log.statements.length;
        }
        print(
          '$name\n   saved ${done.summary}\n   quiet ${until.summary}\n   UI block ${block.summary}\n   statements $statements',
        );
        print('   providers ${updates.all}');
        if (details) {
          for (final s in log.statements) {
            print(
              '      ${s.ms.toStringAsFixed(1).padLeft(6)} ms ${'${s.rows}'.padLeft(5)}  ${short(s.sql, 130)}',
            );
          }
        }
      }

      print('\n== $size');
      final meal = container.read(activeMealsProvider)[4];
      MealMark markOf(int i) => MealMark(
        mealId: meal.id,
        date: today.plusDays(-2),
        status: i.isEven ? MarkStatus.eaten : MarkStatus.skipped,
        halfPlates: 2,
        vendorId: meal.days[0].vendorId,
      );
      await scenario(
        'mark one meal',
        (i) => container.read(markProvider.notifier).save(markOf(i)),
        details: size == '3 years',
      );
      await scenario(
        'auto mark check that finds nothing',
        (i) => container.read(autoMarkProvider.notifier).catchUp(),
      );
      await scenario(
        'reload every query',
        (i) async => container.read(syncAccountForPerf).reload(),
        details: size == '3 years',
      );
      await container.read(syncWorkerProvider.notifier).syncNow();
      server.requests.clear();
      await scenario(
        'sync that finds nothing',
        (i) => container.read(syncWorkerProvider.notifier).syncNow(),
        details: size == '3 years',
      );
      print('   requests ${server.requests.length} in 24');
      server.requests.clear();
      await scenario('sync with one change', (i) async {
        await container.read(markProvider.notifier).save(markOf(i + 1));
        await settle(Stopwatch()..start());
        log.statements.clear();
        await container.read(syncWorkerProvider.notifier).syncNow();
      });
      print('   requests ${server.requests.length} in 24');
      container.dispose();
      await Future<void>.delayed(const Duration(milliseconds: 100));
      await db.close();
    }, timeout: const Timeout(Duration(minutes: 2)));
  }
}
