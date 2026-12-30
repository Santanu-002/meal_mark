import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_theme.dart';

void main() {
  for (final variant in AppButtonVariant.values) {
    testWidgets('${variant.name} button can be pressed, except while loading '
        'or disabled', (tester) async {
      var presses = 0;

      Future<Size> press({
        bool isLoading = false,
        bool isEnabled = true,
      }) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: Center(
              child: AppButton(
                label: 'Save',
                variant: variant,
                isLoading: isLoading,
                onPressed: isEnabled ? () => presses++ : null,
              ),
            ),
          ),
        );
        await tester.tap(find.byType(AppButton));
        await tester.pump(const Duration(seconds: 1));
        return tester.getSize(find.byType(AppButton));
      }

      final size = await press();
      expect(presses, 1);

      expect(await press(isLoading: true), size);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await press(isEnabled: false);
      expect(presses, 1);
    });
  }
}
