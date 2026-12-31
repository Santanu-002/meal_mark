// ignore_for_file: type=lint
import 'dart:async';

import 'package:drift/drift.dart' show DatabaseConnection, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show MaterialLocalizations;

import 'package:meal_mark/app/app.dart';
import 'package:meal_mark/app/bootstrap/app_bootstrap.dart';
import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/calendar_grid.dart';

import 'perf.dart';
import 'perf_app.dart';

void main() {
  for (final semantics in [true, false]) {
    testWidgets(
      'frames',
      (tester) async {
        driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
        tester.view
          ..physicalSize = const Size(390, 844)
          ..devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        // A short history, so that the database is not what is measured.
        final db = AppDatabase(
          DatabaseConnection(
            NativeDatabase(copyOf('1 month', 'g')),
            closeStreamsSynchronously: true,
          ),
        );
        final app = PerfApp(db);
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
        final open = Stopwatch()..start();
        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: const MealMarkApp(),
          ),
        );
        final first = open.elapsedMicroseconds / 1000;
        await tester.pumpAndSettle();
        await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();
        print(
          '\nsemantics $semantics; first frame of the app (cold code) ${first.toStringAsFixed(0)} ms',
        );

        final month = Times(), grid = Times(), none = Times(), mark = Times();
        await tester.ensureVisible(find.byTooltip('Previous month'));
        for (var i = 0; i < 40; i++) {
          await tester.tap(
            find.byTooltip(i.isEven ? 'Previous month' : 'Next month'),
          );
          final t = i < 15 ? Times() : month;
          await t.measure(() => tester.pump());
          await tester.pumpAndSettle();
          (i < 15 ? Times() : none).measureSync(() {});
          final element = find.byType(CalendarGrid).evaluate().single;
          element.markNeedsBuild();
          await (i < 15 ? Times() : grid).measure(() => tester.pump());
          await tester.pumpAndSettle();
        }
        final today = container.read(todayProvider);
        final meal = container.read(activeMealsProvider)[4];
        for (var i = 0; i < 30; i++) {
          unawaited(
            container
                .read(markProvider.notifier)
                .save(
                  MealMark(
                    mealId: meal.id,
                    date: today.plusDays(-1),
                    status: i.isEven ? MarkStatus.skipped : MarkStatus.eaten,
                    halfPlates: 2,
                    vendorId: meal.days[0].vendorId,
                  ),
                ),
          );
          await (i < 10 ? Times() : mark).measure(() => tester.pump());
          await tester.pumpAndSettle();
        }
        print('month change, the frame   ${month.summary}');
        print('the calendar grid alone   ${grid.summary}');
        print('mark one, the frame + db  ${mark.summary}');
        final names = MaterialLocalizations.of(
          find.byType(CalendarGrid).evaluate().single,
        );
        final describe = Times();
        for (var i = 0; i < 30; i++) {
          (i < 10 ? Times() : describe).measureSync(() {
            for (var d = 0; d < 31; d++)
              names.formatFullDate(today.plusDays(-d));
          });
        }
        print('31 full dates for screen readers ${describe.summary}');
        await tester.pumpWidget(const SizedBox());
        container.dispose();
        await tester.pump(const Duration(seconds: 1));
        unawaited(db.close());
        await tester.pump(const Duration(seconds: 1));
      },
      timeout: const Timeout(Duration(minutes: 2)),
      semanticsEnabled: semantics,
    );
  }
}
