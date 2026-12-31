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
}
