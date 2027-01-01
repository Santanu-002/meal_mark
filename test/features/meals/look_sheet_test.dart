import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/features/meals/domain/entities/label_color.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_form.dart';
import 'package:meal_mark/features/meals/presentation/widgets/vendor_form.dart';

void main() {
  const one = 13 * 60;
  const everyDay = {1: one, 2: one, 3: one, 4: one, 5: one, 6: one, 7: one};
  final lunch = Meal(
    id: 'lunch',
    name: 'Lunch',
    icon: MealIcon.lunch,
    color: LabelColor.green,
    startsOn: DateTime.utc(2026),
  ).withTimes(everyDay);

  late Meal savedMeal;
  late Vendor savedVendor;

  Future<void> pump(WidgetTester tester, Widget form) =>
      tester.pumpWidget(MaterialApp(theme: AppTheme.light, home: form));

  Future<void> pumpMeal(WidgetTester tester, [Meal? meal]) => pump(
    tester,
    MealForm(
      meal: meal,
      others: const [],
      onSaved: (meal) => savedMeal = meal,
      onRemoved: (_) {},
    ),
  );

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> open(WidgetTester tester) =>
      tap(tester, find.byTooltip('Change the icon and color'));

  Future<void> choose(WidgetTester tester, String option) =>
      tap(tester, find.bySemanticsLabel(option));

  Future<void> save(WidgetTester tester) =>
      tap(tester, find.widgetWithText(AppButton, 'Save').last);

  testWidgets('a new meal gets an icon and a color', (tester) async {
    await pumpMeal(tester);
    await open(tester);
    await choose(tester, 'Dinner');
    await tap(tester, find.text('Color'));
    await choose(tester, 'Blue');
    await save(tester);
    await tester.enterText(find.byType(TextFormField), 'Supper');
    await save(tester);

    expect(savedMeal.icon, MealIcon.dinner);
    expect(savedMeal.color, LabelColor.blue);
  });

  testWidgets('a saved meal keeps its times, and can leave the color to the '
      'app', (tester) async {
    await pumpMeal(tester, lunch);
    await open(tester);
    await choose(tester, 'Dinner');
    await tap(tester, find.text('Color'));
    await choose(tester, 'Automatic');
    await save(tester);
    await save(tester);

    expect(savedMeal, lunch.copyWith(icon: MealIcon.dinner, color: null));
  });

  testWidgets('closing the sheet changes nothing', (tester) async {
    await pumpMeal(tester, lunch);
    await open(tester);
    await choose(tester, 'Dinner');
    await tester.tapAt(const Offset(200, 20));
    await tester.pumpAndSettle();
    await save(tester);

    expect(savedMeal, lunch);
  });

  testWidgets('a provider always has a color', (tester) async {
    await pump(
      tester,
      VendorForm(
        vendor: const Vendor(id: 'g', name: 'Gupta', color: LabelColor.green),
        meals: const [],
        others: const [],
        onSaved: (vendor, _) => savedVendor = vendor,
        onRemoved: (_) {},
      ),
    );
    await open(tester);
    await choose(tester, 'Home');
    await tap(tester, find.text('Color'));
    expect(find.bySemanticsLabel('Automatic'), findsNothing);
    await choose(tester, 'Blue');
    await save(tester);
    await save(tester);

    expect(savedVendor.icon, VendorIcon.home);
    expect(savedVendor.color, LabelColor.blue);
  });

  testWidgets('fits a small phone with large text', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 600)
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await pumpMeal(tester, lunch);
    await open(tester);
    await tap(tester, find.text('Color'));
    expect(tester.takeException(), isNull);
  });
}
