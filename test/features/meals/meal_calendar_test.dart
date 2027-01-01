import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/calendar_grid.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_calendar.dart';

void main() {
  /// A calendar on 10 June 2026, with something below it.
  Future<void> pumpCalendar(
    WidgetTester tester, {
    required DateTime startsOn,
    required Stream<List<MealMark>> Function() marks,
  }) async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final lunch = Meal(
      id: 'lunch',
      name: 'Lunch',
      icon: MealIcon.lunch,
      startsOn: startsOn,
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ownerIdProvider.overrideWithValue(Guest.id),
          sharedPreferencesProvider.overrideWithValue(preferences),
          todayProvider.overrideWithValue(DateTime.utc(2026, 6, 10)),
          mealsProvider.overrideWith((_) => Stream.value([lunch])),
          vendorsProvider.overrideWith((_) => Stream.value(const [])),
          holidayRulesProvider.overrideWith((_) => Stream.value(const [])),
          marksProvider.overrideWith((_, _) => marks()),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: AppScaffold(
            layout: AppScaffoldLayout.scroll,
            body: Column(
              children: [
                MealCalendar(onDayTap: (_) {}),
                const Text('Below'),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('only the marks wait to load, not the dates', (tester) async {
    await pumpCalendar(
      tester,
      startsOn: DateTime.utc(2026),
      marks: Stream.empty,
    );

    expect(find.text('30'), findsOneWidget);
    expect(find.bySubtype<Bone>(), findsNWidgets(30));
  });

  testWidgets('says below the dates what the colors stand for', (tester) async {
    await pumpCalendar(
      tester,
      startsOn: DateTime.utc(2026, 6),
      marks: () => Stream.value(const []),
    );
    await tester.pumpAndSettle();
    final name = find.text('No provider');
    final place = tester.getTopLeft(name);
    expect(place.dy, greaterThan(tester.getBottomLeft(find.text('30')).dy));

    // It stays there while the dates slide.
    final finger = await tester.startGesture(
      tester.getCenter(find.byType(CalendarGrid)),
    );
    await finger.moveBy(const Offset(-40, 0));
    await finger.moveBy(const Offset(-100, 0));
    await tester.pump();
    expect(find.byType(CalendarGrid), findsNWidgets(2));
    expect(tester.getTopLeft(name), place);
    await finger.up();
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(name), place);

    // Nothing shows before the first meal.
    await tester.tap(find.byTooltip('Previous month'));
    await tester.pumpAndSettle();
    expect(find.text('May 2026'), findsOneWidget);
    expect(name, findsNothing);
  });

  testWidgets('what is below stays in place on moving to other dates', (
    tester,
  ) async {
    await pumpCalendar(
      tester,
      startsOn: DateTime.utc(2026, 6, 8),
      marks: () => Stream.value(const []),
    );
    Future<double> tap(String button) async {
      await tester.tap(find.byTooltip(button));
      await tester.pumpAndSettle();
      return tester.getTopLeft(find.text('Below')).dy;
    }

    // Before the first meal, a week has no icons.
    final week = await tap('Show a week');
    expect(await tap('Previous week'), week);
    expect(await tap('Previous week'), week);

    // May has six weeks, and June and April have five.
    final may = await tap('Show a month');
    expect(may, greaterThan(week));
    expect(await tap('Previous month'), may);
    expect(await tap('Show a week'), week);
  });

  group('swiping', () {
    final calendar = find.byType(CalendarGrid);

    Future<void> pump(WidgetTester tester) => pumpCalendar(
      tester,
      startsOn: DateTime.utc(2026),
      marks: () => Stream.value(const []),
    );

    Future<void> swipe(WidgetTester tester, double distance) async {
      await tester.timedDrag(
        calendar,
        Offset(distance, 0),
        const Duration(milliseconds: 300),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('moves on to the next month and back', (tester) async {
      await pump(tester);
      expect(find.text('June 2026'), findsOneWidget);

      await swipe(tester, -200);
      expect(find.text('July 2026'), findsOneWidget);
      expect(find.text('31'), findsOneWidget);
      expect(calendar, findsOneWidget);

      await swipe(tester, 200);
      await swipe(tester, 200);
      expect(find.text('May 2026'), findsOneWidget);
      expect(find.byTooltip('Back to today'), findsOneWidget);
    });

    testWidgets('moves by a week if a week shows', (tester) async {
      await pump(tester);
      await tester.tap(find.byTooltip('Show a week'));
      await tester.pumpAndSettle();
      expect(find.text('Jun 7 – Jun 13'), findsOneWidget);

      await swipe(tester, -200);
      expect(find.text('Jun 14 – Jun 20'), findsOneWidget);
      // The week of today again, not the first of the month.
      await swipe(tester, 200);
      expect(find.text('Jun 7 – Jun 13'), findsOneWidget);
    });

    testWidgets('follows the finger, and returns if it lets go early', (
      tester,
    ) async {
      await pump(tester);
      final left = tester.getTopLeft(calendar).dx;
      final finger = await tester.startGesture(tester.getCenter(calendar));
      await finger.moveBy(const Offset(-30, 0));
      await finger.moveBy(const Offset(-100, 0));
      await tester.pump();

      expect(calendar, findsNWidgets(2));
      expect(tester.getTopLeft(calendar.first).dx, lessThan(left));
      expect(
        tester.getTopLeft(calendar.last).dx,
        greaterThan(tester.getTopLeft(calendar.first).dx),
      );

      await tester.pump(const Duration(seconds: 1));
      await finger.up();
      await tester.pumpAndSettle();
      expect(find.text('June 2026'), findsOneWidget);
      expect(tester.getTopLeft(calendar).dx, left);
    });

    testWidgets('two quick taps move by two months', (tester) async {
      await pump(tester);
      await tester.tap(find.byTooltip('Next month'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      await tester.tap(find.byTooltip('Next month'));
      await tester.pumpAndSettle();
      expect(find.text('August 2026'), findsOneWidget);
      expect(calendar, findsOneWidget);
    });
  });
}
