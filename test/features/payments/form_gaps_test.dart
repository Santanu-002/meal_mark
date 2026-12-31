import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_detail_fields.dart';
import 'package:meal_mark/features/meals/presentation/widgets/plates_dropdown.dart';
import 'package:meal_mark/features/payments/constants/menu_strings.dart';
import 'package:meal_mark/features/payments/presentation/widgets/menu_day_fields.dart';
import 'package:meal_mark/features/payments/presentation/widgets/menu_sheet.dart';
import 'package:meal_mark/features/payments/presentation/widgets/price_sheet.dart';

/// Something that has nothing to say leaves no gap where it would be.
void main() {
  final today = DateTime.utc(2027);

  Future<void> pump(WidgetTester tester, Widget child) async {
    tester.view
      ..physicalSize = const Size(390, 2400)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [vendorsProvider.overrideWithValue(const AsyncData([]))],
        child: MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(body: SingleChildScrollView(child: child)),
        ),
      ),
    );
  }

  double gap(WidgetTester tester, Finder above, Finder below) =>
      tester.getRect(below).top - tester.getRect(above.last).bottom;

  testWidgets('above the buttons of a price', (tester) async {
    await pump(
      tester,
      PriceSheet(
        vendorId: 'sharma',
        meals: const [],
        today: today,
        earliest: today,
        previewOf: (_) => (effect: null, replacesOther: false),
        onSaved: (_) {},
        onRemoved: () {},
      ),
    );
    expect(
      gap(tester, find.byType(AppMoneyField), find.byType(EditActions)),
      AppSpacing.lg,
    );
  });

  testWidgets('above the buttons of a menu, unless a price is missing', (
    tester,
  ) async {
    await pump(
      tester,
      MenuSheet(
        vendorId: 'sharma',
        menu: const [],
        last: const [],
        meals: const [],
        today: today,
        earliest: today,
        previewOf: (_) => (effect: null, replacesOther: false),
        onSaved: (_) {},
        onRemoved: () {},
      ),
    );
    final lastDay = find.byType(MenuDayFields);
    expect(gap(tester, lastDay, find.byType(EditActions)), AppSpacing.lg);

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    final error = find.text(MenuStrings.dayRequired);
    expect(gap(tester, lastDay, error), AppSpacing.md);
  });

  testWidgets('above the plates of a meal, without any provider', (
    tester,
  ) async {
    await pump(
      tester,
      MarkDetailFields(
        MealMark(
          mealId: 'lunch',
          date: today,
          status: MarkStatus.planned,
          halfPlates: Meal.onePlate,
        ),
        usualPrice: null,
        onChanged: (_) {},
      ),
    );
    expect(
      gap(tester, find.byType(AppTimeField), find.byType(PlatesDropdown)),
      AppSpacing.md,
    );
  });
}
