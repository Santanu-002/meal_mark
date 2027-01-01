import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/meals/presentation/screens/day_screen.dart';
import 'package:meal_mark/features/meals/presentation/widgets/day_meals.dart';

import 'test_app.dart';

void main() {
  late TestApp app;

  const names = DefaultMaterialLocalizations();
  final today = DateTime.now().dateOnly;

  setUp(() async {
    app = TestApp();
    await app.addMeal(Guest.id);
  });

  Future<void> openDay(WidgetTester tester, DateTime date) async {
    app.phone.openedNow.add(date.isoDate);
    await app.pump(tester, session: const Guest());
  }

  Future<void> tap(WidgetTester tester, String label) async {
    await tester.tap(find.byTooltip(label));
    await tester.pumpAndSettle();
  }

  String titleOf(DateTime date) => [
    names.formatMediumDate(date),
    if (date.year != today.year) names.formatYear(date),
  ].join(', ');

  void expectDay(WidgetTester tester, DateTime date) {
    final bar = find.descendant(
      of: find.byType(DayScreen),
      matching: find.byType(AppBar),
    );
    expect(
      find.descendant(of: bar, matching: find.text(titleOf(date))),
      findsOneWidget,
    );
    final meals = find.descendant(
      of: find.byType(DayScreen),
      matching: find.byType(DayMeals),
    );
    expect(tester.widget<DayMeals>(meals).date, date);
  }

  testWidgets('goes to the day before and the one after', (tester) async {
    await openDay(tester, today);
    expectDay(tester, today);

    await tap(tester, 'Previous day');
    expectDay(tester, today.plusDays(-1));
    await tap(tester, 'Next day');
    await tap(tester, 'Next day');
    expectDay(tester, today.plusDays(1));
  });

  testWidgets('also by swiping, on the meals or below them', (tester) async {
    await openDay(tester, today);
    await tester.flingFrom(const Offset(50, 200), const Offset(300, 0), 1000);
    await tester.pumpAndSettle();
    expectDay(tester, today.plusDays(-1));

    await tester.flingFrom(const Offset(350, 600), const Offset(-300, 0), 1000);
    await tester.pumpAndSettle();
    expectDay(tester, today);
  });

  testWidgets('goes straight to a chosen date', (tester) async {
    final shown = DateTime.utc(today.year, today.month - 1, 10);
    await openDay(tester, shown);
    await tap(tester, 'Choose a date');
    await tester.tap(
      find.descendant(
        of: find.byType(DatePickerDialog),
        matching: find.text('20'),
      ),
    );
    await tester.tapText('OK');
    expectDay(tester, shown.plusDays(10));

    // Closing it changes nothing.
    await tap(tester, 'Choose a date');
    await tester.tapText('Cancel');
    expectDay(tester, shown.plusDays(10));
  });

  testWidgets('can choose a date from far outside the range to pick', (
    tester,
  ) async {
    await openDay(tester, DateTime.utc(today.year - 8));
    await tap(tester, 'Choose a date');
    expect(tester.takeException(), isNull);
    expect(find.byType(DatePickerDialog), findsOneWidget);
  });

  testWidgets('marks a meal on the day that shows', (tester) async {
    await openDay(tester, today);
    await tap(tester, 'Previous day');
    await tester.tap(
      find.descendant(
        of: find.byType(DayScreen),
        matching: find.byTooltip('Eaten'),
      ),
    );
    await tester.pumpAndSettle();

    final marks = await app.database.select(app.database.mealMarks).get();
    expect(marks.single.date, today.plusDays(-1));
  });

  testWidgets('fits a small phone with large text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await openDay(tester, today);
    tester.view.physicalSize = const Size(320, 640);
    await tester.pumpAndSettle();
    await tap(tester, 'Previous day');
    expect(tester.takeException(), isNull);
  });
}
