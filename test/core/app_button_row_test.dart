import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_theme.dart';

void main() {
  Future<(Rect, Rect)> pumpRow(WidgetTester tester, double textScale) async {
    tester.view
      ..physicalSize = const Size(320, 640)
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Center(
          child: AppButtonRow(
            primary: AppButton(label: 'Save', onPressed: () {}),
            secondary: AppButton(label: 'Remove', onPressed: () {}),
          ),
        ),
      ),
    );
    Rect rectOf(String label) =>
        tester.getRect(find.widgetWithText(AppButton, label));
    return (rectOf('Save'), rectOf('Remove'));
  }

  testWidgets('the main button fills the rest of the row', (tester) async {
    final (save, remove) = await pumpRow(tester, 1);
    expect(save.top, remove.top);
    expect(save.left, greaterThan(remove.right));
    expect(save.width, greaterThan(remove.width));
    expect(save.right, 320);
  });

  testWidgets('very large text stacks the buttons', (tester) async {
    final (save, remove) = await pumpRow(tester, 2);
    expect(save.bottom, lessThan(remove.top));
    expect(save.width, remove.width);
  });
}
