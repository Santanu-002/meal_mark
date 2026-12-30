import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';

void main() {
  for (final variant in AppIconButtonVariant.values) {
    testWidgets('${variant.name}: has a label and can be disabled', (
      tester,
    ) async {
      var taps = 0;
      Future<void> pump(VoidCallback? onPressed) => tester.pumpWidget(
        MaterialApp(
          home: Material(
            child: Center(
              child: AppIconButton(
                label: 'Skip',
                icon: Icons.remove_rounded,
                variant: variant,
                onPressed: onPressed,
              ),
            ),
          ),
        ),
      );

      await pump(() => taps++);
      await tester.tap(find.byTooltip('Skip'));
      await pump(null);
      await tester.tap(find.byTooltip('Skip'));

      expect(taps, 1);
    });
  }
}
