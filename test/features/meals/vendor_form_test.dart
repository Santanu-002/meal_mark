import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/features/meals/domain/entities/label_color.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/widgets/vendor_form.dart';
import 'package:meal_mark/features/meals/presentation/widgets/weekday_tile.dart';

void main() {
  const one = 13 * 60;
  const gupta = Vendor(id: 'g', name: 'Gupta', color: LabelColor.green);
  Meal meal(MealIcon icon) => Meal(
    id: icon.name,
    name: icon.name,
    icon: icon,
    startsOn: DateTime.utc(2026),
  );

  late Vendor saved;
  late List<Meal> changed;

  Future<void> pump(
    WidgetTester tester,
    List<Meal> meals, {
    List<Vendor> others = const [],
    double textScale = 1,
  }) async {
    tester.view
      ..physicalSize = const Size(320, 1600)
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: VendorForm(
          meals: meals,
          others: others,
          onSaved: (vendor, meals) => (saved, changed) = (vendor, meals),
          onRemoved: (_) {},
        ),
      ),
    );
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Finder tile(int weekday) => find.byWidgetPredicate(
    (widget) => widget is WeekdayTile && widget.weekday == weekday,
  );

  Future<void> save(WidgetTester tester) async {
    await tester.enterText(find.byType(TextFormField), 'Sharma');
    await tap(tester, find.widgetWithText(AppButton, 'Save'));
  }

  testWidgets('chooses meals, their days, and another time on a day', (
    tester,
  ) async {
    await pump(tester, [meal(MealIcon.lunch), meal(MealIcon.dinner)]);
    expect(find.byType(WeekdayTile), findsNothing);

    await tap(tester, find.widgetWithText(ChoiceChip, 'lunch'));
    expect(find.byType(WeekdayTile), findsNWidgets(7));
    await tap(tester, tile(DateTime.tuesday));

    await tap(tester, find.text('Different time on a day'));
    await tap(tester, find.widgetWithText(AppButton, 'Sun'));
    await tap(tester, find.widgetWithText(MenuItemButton, 'Wednesday'));
    expect(find.widgetWithText(AppButton, 'Wed'), findsOneWidget);

    await tap(tester, find.widgetWithText(AppButton, '1:00 PM').last);
    await tap(tester, find.text('AM'));
    await tap(tester, find.text('OK'));
    await save(tester);

    expect(saved.name, 'Sharma');
    expect(changed.single.timesFrom(saved.id), {
      1: one,
      3: 60,
      4: one,
      5: one,
      6: one,
      7: one,
    });
  });

  testWidgets('shows the days of another provider, and can take one', (
    tester,
  ) async {
    await pump(
      tester,
      [
        meal(MealIcon.lunch).withTimesFrom('g', {1: one, 2: one}),
        meal(MealIcon.dinner),
      ],
      others: [gupta],
    );
    await tap(tester, find.widgetWithText(ChoiceChip, 'lunch'));
    expect(find.textContaining('Mon, Tue: from Gupta'), findsOneWidget);

    await tap(tester, tile(DateTime.monday));
    expect(find.textContaining('Tue: from Gupta'), findsOneWidget);
    await save(tester);

    expect(changed.single.timesFrom('g'), {2: one});
    expect(changed.single.timesFrom(saved.id).keys, [1, 3, 4, 5, 6, 7]);
  });

  testWidgets('fits a small phone with large text', (tester) async {
    await pump(tester, [meal(MealIcon.lunch)], textScale: 2);
    await tap(tester, find.text('Different time on a day'));
    expect(tester.takeException(), isNull);
  });
}
