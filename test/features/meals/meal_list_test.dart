import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_list.dart';

void main() {
  List<Meal>? reordered;
  Meal? tapped;

  Future<void> pumpList(WidgetTester tester) async {
    reordered = null;
    tapped = null;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: MealList(
            meals: [
              for (final icon in [MealIcon.lunch, MealIcon.dinner])
                Meal(
                  id: icon.name,
                  name: icon.name,
                  icon: icon,
                  startsOn: DateTime.utc(2026, 12),
                ),
            ],
            onTap: (meal) => tapped = meal,
            onReordered: (meals) => reordered = meals,
          ),
        ),
      ),
    );
  }

  testWidgets('a dragged meal is only its card, and can be dropped elsewhere', (
    tester,
  ) async {
    await pumpList(tester);
    final drag = await tester.startGesture(
      tester.getCenter(find.byIcon(AppIcons.drag).first),
    );
    await tester.pump(const Duration(milliseconds: 100));
    await drag.moveBy(const Offset(0, 60));
    await tester.pump(const Duration(milliseconds: 300));
    await drag.moveBy(const Offset(0, 60));
    await tester.pump(const Duration(milliseconds: 300));

    // Nothing with its own background sits between the card and the overlay.
    final behindCard = find.ancestor(
      of: find.widgetWithText(Card, 'lunch'),
      matching: find.byWidgetPredicate(
        (widget) => widget is Material && widget.elevation > 0,
      ),
    );
    expect(behindCard, findsNothing);
    await drag.up();
    await tester.pumpAndSettle();
    expect(reordered?.map((meal) => meal.id), ['dinner', 'lunch']);
  });

  testWidgets('a long press anywhere drags a meal, and a tap opens it', (
    tester,
  ) async {
    await pumpList(tester);
    await tester.tap(find.text('lunch'));
    expect(tapped?.id, 'lunch');

    tapped = null;
    final drag = await tester.startGesture(
      tester.getCenter(find.text('lunch')),
    );
    await tester.pump(const Duration(seconds: 1));
    await drag.moveBy(const Offset(0, 60));
    await tester.pump(const Duration(milliseconds: 300));
    await drag.moveBy(const Offset(0, 60));
    await tester.pump(const Duration(milliseconds: 300));
    await drag.up();
    await tester.pumpAndSettle();

    expect(reordered?.map((meal) => meal.id), ['dinner', 'lunch']);
    expect(tapped, isNull);
  });
}
