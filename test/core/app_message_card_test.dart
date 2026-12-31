import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget child) => tester.pumpWidget(
    MaterialApp(
      home: Material(child: Center(child: child)),
    ),
  );

  testWidgets('a message can only be closed if there is a way to', (
    tester,
  ) async {
    var closed = 0;
    Future<void> pumpCard(VoidCallback? onClose) => pump(
      tester,
      AppMessageCard(
        title: 'A title that is long enough to reach the button in the corner',
        message: 'Message',
        actions: const [],
        onClose: onClose,
      ),
    );

    await pumpCard(null);
    expect(find.byTooltip('Close'), findsNothing);

    await pumpCard(() => closed++);
    final title = tester.getRect(find.textContaining('A title'));
    expect(title.overlaps(tester.getRect(find.byTooltip('Close'))), isFalse);
    await tester.tap(find.byTooltip('Close'));
    expect(closed, 1);
  });
}
