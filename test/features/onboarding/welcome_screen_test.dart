import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/features/onboarding/presentation/screens/welcome_screen.dart';

void main() {
  const screens = {
    'a phone': Size(390, 844),
    'a small phone': Size(320, 480),
    'landscape': Size(844, 390),
  };

  for (final MapEntry(key: name, value: size) in screens.entries) {
    testWidgets('sign-in is reachable on $name with large text', (
      tester,
    ) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: AppTheme.light,
            home: const WelcomeScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Continue with Google'));
      await tester.pumpAndSettle();

      expect(find.text('Continue with Google').hitTestable(), findsOneWidget);
    });
  }
}
