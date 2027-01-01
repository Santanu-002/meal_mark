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
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/price_change.dart';
import 'package:meal_mark/features/payments/presentation/widgets/menu_day_fields.dart';
import 'package:meal_mark/features/payments/presentation/widgets/menu_form.dart';
import 'package:meal_mark/features/payments/presentation/widgets/price_sheet.dart';

/// Something that has nothing to say leaves no gap where it would be.
void main() {
  final today = DateTime.utc(2027);
  final change = PriceChange(
    PaymentTerms(
      vendorId: 'sharma',
      countFrom: today,
      billFrom: today,
      fixedFrom: today,
    ),
    prices: const [],
    today: today,
  );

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
        change: change,
        meals: const [],
        onSaved: (_) {},
        onRemoved: () {},
      ),
    );
    expect(
      gap(tester, find.byType(AppMoneyField), find.byType(EditActions)),
      AppSpacing.lg,
    );
  });

  testWidgets('above the days of a menu, unless a price is missing', (
    tester,
  ) async {
    await pump(
      tester,
      SizedBox(
        height: 2400,
        child: MenuForm(
          change: change,
          last: const [],
          meals: const [],
          onSaved: (_, {removed = const []}) {},
        ),
      ),
    );
    final dates = find.byType(SideBySide).first;
    final monday = find.byType(MenuDayFields).first;
    expect(gap(tester, dates, monday), AppSpacing.md);

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    final error = find.text(MenuStrings.dayRequired);
    expect(gap(tester, dates, error), AppSpacing.md);
    expect(gap(tester, error, monday), AppSpacing.md);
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
