import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/features/meals/presentation/widgets/different_time_row.dart';

void main() {
  testWidgets('the day and time look alike, with their icons at the end', (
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

    for (final (button, label, icon) in [
      (day, 'Mon', AppIcons.expand),
      (time, '12:30 PM', AppIcons.time),
    ]) {
      final box = tester.getRect(button);
      final start = tester.getRect(find.text(label)).left - box.left;
      final end = box.right - tester.getRect(find.byIcon(icon)).right;
      expect(start, end);
    }
  });
}
