import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/features/meals/presentation/widgets/different_time_row.dart';

void main() {
  testWidgets('the day and time are the same size, with the arrow at the end', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: DifferentTimeRow(
            weekday: 1,
            minute: 12 * 60 + 30,
            otherWeekdays: const [2, 3],
            onWeekdayChanged: (_) {},
            onMinuteChanged: (_) {},
            onRemoved: () {},
          ),
        ),
      ),
    );

    final day = find.widgetWithText(AppButton, 'Mon');
    final time = find.widgetWithText(AppButton, '12:30 PM');
    expect(tester.getSize(day), tester.getSize(time));

    final button = tester.getRect(day);
    final label = tester.getRect(find.text('Mon'));
    final arrow = tester.getRect(find.byIcon(Icons.expand_more_rounded));
    expect(label.left - button.left, button.right - arrow.right);
  });
}
