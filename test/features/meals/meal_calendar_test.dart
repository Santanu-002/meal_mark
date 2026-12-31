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
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_calendar.dart';

void main() {
  testWidgets('only the marks wait to load, not the dates', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final lunch = Meal(
      id: 'lunch',
      name: 'Lunch',
      icon: MealIcon.lunch,
      startsOn: DateTime.utc(2026),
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
          marksProvider.overrideWith((_, _) => const Stream.empty()),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: AppScaffold(body: MealCalendar(onDayTap: (_) {})),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('30'), findsOneWidget);
    expect(find.bySubtype<Bone>(), findsNWidgets(30));
  });
}
