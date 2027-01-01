import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/domain/repositories/auth_repository.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_di_providers.dart';
import 'package:meal_mark/features/onboarding/presentation/screens/welcome_screen.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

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

      final auth = MockAuthRepository();
      when(() => auth.session).thenReturn(const SignedOut());
      when(auth.watchSession).thenAnswer((_) => const Stream.empty());

      await tester.pumpWidget(
        ProviderScope(
          overrides: [authRepositoryProvider.overrideWithValue(auth)],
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
