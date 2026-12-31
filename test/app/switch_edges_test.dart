import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';

import 'test_app.dart';

/// A switch is tapped, and splashes, from one edge of the page to the other.
void main() {
  late TestApp app;

  setUp(() => app = TestApp());

  void expectFromEdgeToEdge(WidgetTester tester, String label) {
    final field = tester.getRect(find.widgetWithText(AppSwitchField, label));
    expect((field.left, field.right), (0, tester.view.physicalSize.width));
    // Its text still lines up with the rest of the page.
    expect(tester.getTopLeft(find.text(label)).dx, AppSpacing.lg);
  }

  Future<void> openSettings(WidgetTester tester, String page) async {
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.tapText(page);
  }

  testWidgets('in the marking settings', (tester) async {
    await app.addMeal(Guest.id, autoFrom: DateTime.now());
    await app.pump(tester, session: const Guest());
    await openSettings(tester, 'Marking & notifications');

    expectFromEdgeToEdge(tester, 'Notify me when it’s done');
    final option = tester.getRect(find.byType(AppOptionTile).first);
    expect(option.left, AppSpacing.lg);
  });

  testWidgets('in the sync settings', (tester) async {
    app.stored.add(asha);
    app.syncReturns(right(asha));
    await app.addMeal('1');
    await app.pump(tester, session: const SignedIn('1'));
    await openSettings(tester, 'Sync and backup');

    expectFromEdgeToEdge(tester, 'Sync with my account');
  });

  testWidgets('in the survey', (tester) async {
    app
      ..stored.add(null)
      ..syncReturns(right(newUser));
    when(() => app.profiles.saveName('1', any())).thenAnswer((_) async {
      app.syncReturns(right(asha));
      app.stored.add(asha);
    });
    await app.pump(tester, session: const SignedIn('1', googleName: 'Asha'));
    await tester.tapText('Continue');
    expect(
      tester.getTopLeft(find.text('Which meals do you take?')).dx,
      AppSpacing.lg,
    );
    await tester.tapText('Lunch');
    await tester.tapText('Continue');
    await tester.tapText('Skip');
    await tester.tapText('Automatically');
    expectFromEdgeToEdge(tester, 'Notify me when it’s done');

    await tester.tapText('By hand');
    await tester.tapText('Continue');
    expect(find.text('Finish'), findsOneWidget);
    expectFromEdgeToEdge(
      tester,
      tester.widget<AppSwitchField>(find.byType(AppSwitchField)).label,
    );
  });
}
