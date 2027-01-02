import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_history_item.dart';

void main() {
  for (final (is24Hour, time) in [(true, '21:10'), (false, '9:10 PM')]) {
    testWidgets('shows when a mark changed as $time', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [vendorsProvider.overrideWithValue(const AsyncData([]))],
          child: MaterialApp(
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(alwaysUse24HourFormat: is24Hour),
              child: child!,
            ),
            home: Scaffold(
              body: MarkHistoryItem(
                MarkChange(
                  id: 'change',
                  changedAt: DateTime(2027, 1, 2, 21, 10),
                  mark: MealMark(
                    mealId: 'dinner',
                    date: DateTime.utc(2027, 1, 2),
                    status: MarkStatus.eaten,
                    halfPlates: Meal.onePlate,
                  ),
                ),
                previous: null,
              ),
            ),
          ),
        ),
      );
      expect(find.textContaining(time), findsOneWidget);
    });
  }
}
