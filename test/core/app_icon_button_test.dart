import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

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
                icon: AppIcons.skipped,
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

  testWidgets('a badge is small, but as easy to tap as the others', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: AppIconButton(
            label: 'Change',
            icon: AppIcons.camera,
            variant: AppIconButtonVariant.badge,
            onPressed: () {},
          ),
        ),
      ),
    );

    final visible = find.descendant(
      of: find.byType(IconButton),
      matching: find.byType(Material),
    );
    expect(tester.getSize(visible), const Size.square(AppSizes.badge));
    expect(
      tester.getSize(find.byType(IconButton)),
      const Size.square(AppSizes.minTouchTarget),
    );
  });
}
