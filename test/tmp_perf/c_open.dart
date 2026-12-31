// ignore_for_file: type=lint
import 'dart:async';

import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/app/bootstrap/app_bootstrap.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/home/presentation/providers/home_di_providers.dart';
import 'package:meal_mark/features/home/presentation/providers/home_ready_provider.dart';
import 'package:meal_mark/features/meals/data/datasources/mark_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/price_list.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/payments/domain/ledger.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

import 'perf.dart';
import 'perf_app.dart';

void main() {
  for (final size in sizes.keys) {
    test('open $size', () async {
      final file = copyOf(size, 'c');
      final steps = <String, Times>{};
      final total = Times();
      final withoutAccounts = Times();
      final blocked = Times();
      final log = Log();
      Times at(String step) => steps[step] ??= Times();

      for (var i = 0; i < 22; i++) {
        final isWarm = i >= 6;
        log.statements.clear();
        final db = openLikeApp(file, log);
        final app = PerfApp(db);
        final container = await app.container();
        final block = Blocked();
        final watch = Stopwatch()..start();
        if (i.isEven) {
          await AppBootstrap.loadFirstScreen(container);
          if (isWarm) {
            total.all.add(watch.elapsedMicroseconds / 1000);
            blocked.all.add(block.stop());
          }
        } else {
          Future<void> step(String name, Future<void> Function() run) async {
            final watch = Stopwatch()..start();
            await run();
            if (isWarm) at(name).all.add(watch.elapsedMicroseconds / 1000);
          }

          await step(
            'database open + triggers',
            () => db.customSelect('SELECT 1').get(),
          );
          await step(
            'count launch',
            () => container.read(settingsRepositoryProvider).countLaunch(),
          );
          await step(
            'profile',
            () => container.listen(profileProvider.future, (_, _) {}).read(),
          );
          await step(
            'meals',
            () => container.listen(mealsProvider.future, (_, _) {}).read(),
          );
          await step(
            'account opener',
            () => container
                .listen(accountOpenerProvider.future, (_, _) {})
                .read(),
          );
          await step('home ready: all but accounts', () async {
            final today = container.read(todayProvider);
            final done = Completer<void>();
            final all = [
              vendorsProvider,
              mealPlanProvider(today.wholeMonth),
              marksAroundProvider(today.monthAfter(0)),
              markHistoryProvider(today),
              vendorPricesProvider,
              unconfirmedMarksProvider,
              hasGuestMealsProvider,
              paymentTermsProvider,
              syncStatusProvider,
            ];
            final combined = Provider<bool>(
              (ref) =>
                  [for (final p in all) ref.watch(p as dynamic) as AsyncValue]
                      .every((v) => v.hasValue),
            );
            container.listen(combined, (_, ready) {
              if (ready && !done.isCompleted) done.complete();
            }, fireImmediately: true);
            await done.future;
          });
          if (isWarm) withoutAccounts.all.add(watch.elapsedMicroseconds / 1000);
          await step('home ready: accounts', () async {
            final done = Completer<void>();
            container.listen(homeReadyProvider, (_, home) {
              if (!home.isLoading && !done.isCompleted) done.complete();
            }, fireImmediately: true);
            await done.future;
          });
          block.stop();
        }
        container.dispose();
        await db.close();
      }
      print('\n== $size');
      print('loadFirstScreen        ${total.summary}');
      print('  longest block of UI  ${blocked.summary}');
      print('  without accounts     ${withoutAccounts.summary}');
      steps.forEach(
        (name, times) => print('    ${name.padRight(32)} ${times.summary}'),
      );
      print('  statements ${log.statements.length}');

      // What the accounts are made of.
      final db = openLikeApp(copyOf(size, 'c2'));
      final container = await PerfApp(db).container();
      container.listen(homeReadyProvider, (_, _) {});
      await AppBootstrap.loadFirstScreen(container);
      final terms = container.read(paymentTermsProvider).requireValue;
      final entries = container.read(vendorEntriesProvider).requireValue;
      final prices = container.read(vendorPricesProvider).requireValue;
      final today = container.read(todayProvider);
      final marks = await MarkLocalDataSource(
        db,
      ).getMarks(owner, from: terms.map((t) => t.countFrom).min()!, to: today);
      List<Ledger> ledgers() => [
        for (final t in terms)
          Ledger(
            terms: t,
            entries: entries,
            marks: marks,
            prices: PriceList(prices),
            today: today,
          ),
      ];
      final account = Times(), bills = Times(), same = Times(), rows = Times();
      final copy = [for (final mark in marks) mark.copyWith()];
      for (var i = 0; i < 40; i++) {
        final a = i < 10 ? Times() : account,
            b = i < 10 ? Times() : bills,
            c = i < 10 ? Times() : same,
            d = i < 10 ? Times() : rows;
        a.measureSync(() => [for (final l in ledgers()) l.account]);
        b.measureSync(() => ledgers()[1].bills);
        c.measureSync(() {
          for (var i = 0; i < marks.length; i++) {
            if (marks[i] != copy[i]) throw 'x';
          }
        });
        d.measureSync(() {
          for (final _ in marks) {
            parseIsoDate('2026-01-01');
          }
        });
      }
      print('  accounts of 4 providers ${account.summary}');
      print('  bills of one            ${bills.summary}');
      print('  comparing ${marks.length} marks     ${same.summary}');
      print('  parsing their dates     ${rows.summary}');
      container.dispose();
      await db.close();
    }, timeout: const Timeout(Duration(minutes: 2)));
  }
}
