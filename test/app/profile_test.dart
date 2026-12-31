import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';

import 'test_app.dart';

void main() {
  late TestApp app;

  setUp(() async {
    app = TestApp();
    await app.addMeal(Guest.id);
    await app.addMeal('1', id: 'lunch-1');
  });

  Future<void> openSettings(
    WidgetTester tester, {
    UserSession session = const Guest(),
  }) async {
    await app.pump(tester, session: session);
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
  }

  group('the card in the settings', () {
    testWidgets('shows a guest their name, and its first letter', (
      tester,
    ) async {
      await openSettings(tester);

      expect(find.text('Ravi'), findsOneWidget);
      expect(find.text('R'), findsOneWidget);
      expect(find.text('Your name'), findsNothing);
    });

    testWidgets('also shows which account is signed in', (tester) async {
      const profile = Profile(
        id: '1',
        displayName: 'asha',
        email: 'asha@example.com',
      );
      app.stored.add(profile);
      app.syncReturns(right(profile));

      await openSettings(tester, session: const SignedIn('1'));

      expect(find.text('asha@example.com'), findsOneWidget);
      expect(find.text('A'), findsOneWidget);
    });

    testWidgets('opens the profile, where the name can be changed', (
      tester,
    ) async {
      await openSettings(tester);
      await tester.tapText('Ravi');
      expect(find.text('Profile'), findsOneWidget);

      await tester.enterText(find.byType(AppTextField), 'Ravi Kumar');
      await tester.tapText('Save');

      expect(find.text('Profile'), findsNothing);
      expect(find.text('Ravi Kumar'), findsOneWidget);
    });
  });
}
