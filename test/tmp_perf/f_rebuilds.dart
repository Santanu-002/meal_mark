// ignore_for_file: type=lint
import 'dart:async';

import 'package:drift/drift.dart' show DatabaseConnection, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/app/app.dart';
import 'package:meal_mark/app/bootstrap/app_bootstrap.dart';
import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/features/home/presentation/screens/home_screen.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/screens/day_screen.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

import 'perf.dart';
import 'perf_app.dart';

void main() {
  testWidgets('rebuilds', (tester) async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final db = AppDatabase(
      DatabaseConnection(
        NativeDatabase(copyOf('3 years', 'f')),
        closeStreamsSynchronously: true,
      ),
    );
    // One that the user marks by hand.
    await db.customStatement(
      "UPDATE meals SET auto_from = NULL WHERE name = 'drink'",
    );
    final server = PerfServer();
    await server.fill(db);
    final app = PerfApp(db, server: server);
    late ProviderContainer container;
    unawaited(app.container().then((value) => container = value));
    await tester.pump();
    var isLoaded = false;
    unawaited(
      AppBootstrap.loadFirstScreen(container)
          .whenComplete(() => isLoaded = true),
    );
    while (!isLoaded) {
      await tester.pump(const Duration(milliseconds: 1));
    }
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MealMarkApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    final ours = <String, int>{};
    var all = 0;
    final byPage = <String, int>{};
    debugOnRebuildDirtyWidget = (element, builtOnce) {
      all++;
      final name = '${element.widget.runtimeType}';
      ours[name] = (ours[name] ?? 0) + 1;
      if (element.findAncestorWidgetOfExactType<HomeScreen>() != null) {
        byPage['home'] = (byPage['home'] ?? 0) + 1;
      } else if (element.findAncestorWidgetOfExactType<DayScreen>() != null) {
        byPage['day'] = (byPage['day'] ?? 0) + 1;
      }
    };
    addTearDown(() => debugOnRebuildDirtyWidget = null);

    Future<void> scenario(
      String name,
      Future<void> Function() action, {
      Duration then = Duration.zero,
    }) async {
      all = 0;
      ours.clear();
      byPage.clear();
      await action();
      final watch = Stopwatch()..start();
      await tester.pump();
      final frame = watch.elapsedMicroseconds / 1000;
      if (then > Duration.zero) await tester.pump(then);
      await tester.pumpAndSettle();
      final top = ours.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      const mine = [
        'HomeScreen',
        'HomeNotices',
        'TodaySection',
        'DayMeals',
        'DayMealTile',
        'MealPlanView',
        'OverviewSection',
        'MealCalendar',
        'CalendarHeader',
        'CalendarGrid',
        'CalendarDay',
        'MarkDot',
        'BalanceList',
        'VendorTile',
        'VendorFilter',
        'MealMarkApp',
        'AppScaffold',
        'DayScreen',
        'LoadingText',
        'WeekdayLetters',
      ];
      print(
        '\n$name: $all builds, first frame ${frame.toStringAsFixed(1)} ms, $byPage',
      );
      print(
        '   ${{for (final m in mine)
          if (ours.containsKey(m)) m: ours[m]}}',
      );
      print(
        '   most: ${top.take(8).map((e) => '${e.key} ${e.value}').join(', ')}',
      );
    }

    print('widgets on home: ${tester.allElements.length}');
    await scenario('nothing', () async {});
    await tester.ensureVisible(find.byTooltip('Eaten').first);
    await scenario(
      'mark a meal of today',
      () => tester.tap(find.byTooltip('Eaten').first),
    );
    await scenario(
      'its sync 3 s later',
      () async {},
      then: const Duration(seconds: 4),
    );
    await scenario('sync that finds nothing', () async {
      unawaited(container.read(syncWorkerProvider.notifier).syncNow());
    }, then: const Duration(seconds: 2));
    await scenario(
      'reload',
      () async => container.read(syncAccountForPerf).reload(),
    );
    await tester.ensureVisible(find.byTooltip('Previous month'));
    await scenario(
      'previous month',
      () => tester.tap(find.byTooltip('Previous month')),
    );
    await scenario(
      'previous month again',
      () => tester.tap(find.byTooltip('Previous month')),
    );
    await scenario(
      'to a week',
      () => tester.tap(find.byTooltip('Show a week')),
    );
    await scenario(
      'to a month',
      () => tester.tap(find.byTooltip('Show a month')),
    );
    await scenario(
      'back to today',
      () => tester.tap(find.byTooltip('Back to today')),
    );

    // On a day's page, with home below it.
    final today = container.read(todayProvider);
    await tester.ensureVisible(find.text('15'));
    await scenario('open a day', () => tester.tap(find.text('15')));
    final meal = container.read(activeMealsProvider)[4];
    await scenario('mark a meal on that page', () async {
      unawaited(
        container
            .read(markProvider.notifier)
            .save(
              MealMark(
                mealId: meal.id,
                date: DateTime.utc(today.year, today.month, 15),
                status: MarkStatus.skipped,
                halfPlates: 2,
                vendorId: meal.days[0].vendorId,
              ),
            ),
      );
    });
    await scenario('go back', () => tester.pageBack());

    debugOnRebuildDirtyWidget = null;
    await tester.pumpWidget(const SizedBox());
    container.dispose();
    await tester.pump(const Duration(seconds: 1));
    unawaited(db.close());
    await tester.pump(const Duration(seconds: 1));
  }, timeout: const Timeout(Duration(minutes: 2)));
}
