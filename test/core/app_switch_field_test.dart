import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_theme.dart';

void main() {
  testWidgets('a switch in a sheet can be tapped at its very edge', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(360, 640)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    var value = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Material(
          child: StatefulBuilder(
            builder: (_, setState) => AppSheet(
              title: 'Meal',
              hasSidePadding: false,
              children: [
                const SidePadding(child: Text('Name')),
                AppSwitchField(
                  label: 'Every day',
                  value: value,
                  onChanged: (isOn) => setState(() => value = isOn),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    final field = tester.getRect(find.byType(AppSwitchField));
    expect((field.left, field.right), (0, 360));
    expect(
      tester.getTopLeft(find.text('Every day')).dx,
      tester.getTopLeft(find.text('Name')).dx,
    );

    await tester.tapAt(field.centerLeft + const Offset(1, 0));
    await tester.pumpAndSettle();
    expect(value, isTrue);
  });
}
