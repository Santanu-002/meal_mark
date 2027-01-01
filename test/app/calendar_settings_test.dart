import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/theme/app_colors.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/meals/domain/entities/label_color.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/widgets/calendar_day.dart';
import 'package:meal_mark/features/meals/presentation/widgets/calendar_legend.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_dot.dart';

import '../local_data_sources.dart';
import 'test_app.dart';

void main() {
  late TestApp app;

  setUp(() => app = TestApp());

  testWidgets('the calendar settings show what the colors stand for', (
    tester,
  ) async {
    await app.database.mealSource.saveVendor(
      Guest.id,
      const Vendor(
        id: 'tiffin',
        name: 'Tiffin',
        icon: VendorIcon.tiffin,
        color: LabelColor.brown,
      ),
    );
    await app.addMeal(Guest.id, vendorId: 'tiffin');
    await app.database.mealSource.saveMeal(
      Guest.id,
      Meal(
        id: 'dinner',
        name: 'Dinner',
        icon: MealIcon.dinner,
        color: LabelColor.pink,
        startsOn: DateTime.utc(2026),
      ),
    );
    await app.pump(tester, session: const Guest());
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.tapText('Calendar');

    /// By what it stands for.
    Map<String, Object> legend() {
      final dots = find.descendant(
        of: find.byType(CalendarLegend),
        matching: find.byType(MarkDot),
      );
      final names = find.descendant(
        of: find.byType(CalendarLegend),
        matching: find.byType(Text),
      );
      return Map.fromIterables(
        tester.widgetList<Text>(names).map((name) => name.data!),
        tester.widgetList<MarkDot>(dots).map((dot) => dot.color),
      );
    }

    List<Object> dotsOfDay() => [
      for (final dot in tester.widgetList<MarkDot>(
        find.descendant(
          of: find.byType(CalendarDay).first,
          matching: find.byType(MarkDot),
        ),
      ))
        dot.color,
    ];

    final byProvider = legend();
    expect(byProvider.keys, ['Tiffin', 'No provider']);
    expect(dotsOfDay(), byProvider.values);

    await tester.tapText('The provider');
    await tester.tapText('The meal');
    final byMeal = legend();
    expect(byMeal.keys, ['Lunch', 'Dinner']);
    expect(dotsOfDay(), byMeal.values);
    final palette = AppColors.of(Brightness.light).vendors;
    expect(byMeal, {
      'Lunch': palette.first,
      'Dinner': palette[LabelColor.pink.index],
    });
  });

  testWidgets('the view is the same as on home, and the example shows it', (
    tester,
  ) async {
    await app.addMeal(Guest.id);
    await app.pump(tester, session: const Guest());
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.tapText('Calendar');
    expect(find.byType(CalendarDay), findsAtLeast(28));

    await tester.tapText('Month');
    await tester.tapText('Week');
    expect(find.byType(CalendarDay), findsNWidgets(DateTime.daysPerWeek));

    for (var page = 0; page < 2; page++) {
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
    expect(find.byTooltip('Show a month'), findsOneWidget);
    expect(find.byType(CalendarDay), findsNWidgets(DateTime.daysPerWeek));
  });
}
