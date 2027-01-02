import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/widgets/account_tile.dart';
import 'package:meal_mark/features/auth/presentation/widgets/google_sign_in_button.dart';
import 'package:meal_mark/features/auth/presentation/widgets/sign_in_sheet.dart';

import 'test_app.dart';

void main() {
  late TestApp app;

  const signIn = 'Back up your meals';
  const notifications = 'Know when your meals are marked';

  setUp(() {
    app = TestApp();
    app.stored.add(asha);
    app.syncReturns(right(asha));
    when(() => app.auth.signInWithGoogle())
        .thenAnswer((_) async => right(unit));
  });

  Future<void> openSettings(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
  }

  /// Opens the app anew, with what is saved on the phone.
  Future<void> launch(
    WidgetTester tester, {
    UserSession session = const Guest(),
  }) async {
    await tester.pumpWidget(const SizedBox());
    await app.pump(tester, session: session);
    await openSettings(tester);
  }

  Future<void> close(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Close').first);
    await tester.pumpAndSettle();
  }

  Future<List<bool>> notifies() async => [
    for (final meal in await app.database.select(app.database.meals).get())
      meal.notifiesWhenMarked,
  ];

  testWidgets('the settings are in groups, with the copyright at the end', (
    tester,
  ) async {
    await app.addMeal('1');
    await launch(tester, session: const SignedIn('1'));

    final labels = [
      'Your meals',
      'Meals',
      'Providers',
      'Days off',
      'Preferences',
      'Marking & notifications',
      'Calendar',
      'Account',
      'Sync and backup',
      'Sign out',
      'About',
      'Star on GitHub',
      'Report a problem',
      'Version 1.2.3',
      '© 2027 Santanu Pramanik',
    ];
    final tops = [
      for (final label in labels) tester.getTopLeft(find.text(label)).dy,
    ];
    expect(tops, [...tops]..sort());
    expect(
      tester.getCenter(find.text('Version 1.2.3')).dx,
      moreOrLessEquals(tester.view.physicalSize.width / 2),
    );
  });

  testWidgets('opens the project on GitHub', (tester) async {
    await app.addMeal(Guest.id);
    await launch(tester);
    await tester.tapText('Star on GitHub');
    await tester.tapText('Report a problem');

    const project = 'https://github.com/Santanu-002/meal_mark';
    expect(app.openedLinks, [project, '$project/issues']);
  });

  group('a guest', () {
    setUp(() => app.addMeal(Guest.id));

    testWidgets('can sign in from the banner', (tester) async {
      await launch(tester);
      expect(find.text(signIn), findsOneWidget);
      await tester.tapText('Continue with Google');
      verify(() => app.auth.signInWithGoogle()).called(1);
    });

    testWidgets('can always sign in from the list, also below the banner', (
      tester,
    ) async {
      await launch(tester);
      expect(find.text(signIn), findsOneWidget);
      expect(find.text('Sign out'), findsNothing);

      await tester.tapText('Sign in');
      expect(find.byType(SignInSheet), findsOneWidget);
      await tester.tap(
        find.descendant(
          of: find.byType(SignInSheet),
          matching: find.text('Continue with Google'),
        ),
      );
      await tester.pumpAndSettle();
      verify(() => app.auth.signInWithGoogle()).called(1);
    });

    testWidgets('sees why signing in failed', (tester) async {
      when(() => app.auth.signInWithGoogle())
          .thenAnswer((_) async => left(const ServerFailure('No luck')));
      await launch(tester);
      await tester.tapText('Continue with Google');

      expect(find.text('No luck'), findsOneWidget);
    });

    testWidgets('only spins the sign-in button that was tapped', (
      tester,
    ) async {
      final signIn = Completer<Either<AppFailure, Unit>>();
      when(() => app.auth.signInWithGoogle()).thenAnswer((_) => signIn.future);
      await launch(tester);

      await tester.tap(find.text('Continue with Google'));
      await tester.pump();
      expect(
        find.descendant(
          of: find.byType(GoogleSignInButton),
          matching: find.byType(AppSpinner),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(AccountTile),
          matching: find.byType(AppSpinner),
        ),
        findsNothing,
      );

      // Tapping the other control while busy only opens its sheet, and does not
      // start a second sign-in.
      await tester.ensureVisible(find.text('Sign in'));
      await tester.pump();
      await tester.tap(find.text('Sign in'));
      await tester.pump();
      verify(() => app.auth.signInWithGoogle()).called(1);

      signIn.complete(left(const ServerFailure('No luck')));
      await tester.pumpAndSettle();
      expect(find.byType(SignInSheet), findsOneWidget);
      await tester.closeSheet();

      // Tapping the list row opens the sign-in sheet; its button spins without
      // spinning the banner button behind it or re-showing the banner's error.
      final second = Completer<Either<AppFailure, Unit>>();
      when(() => app.auth.signInWithGoogle()).thenAnswer((_) => second.future);
      await tester.ensureVisible(find.text('Sign in'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sign in'));
      await tester.pumpAndSettle();
      expect(find.byType(SignInSheet), findsOneWidget);
      await tester.tap(
        find.descendant(
          of: find.byType(SignInSheet),
          matching: find.text('Continue with Google'),
        ),
      );
      await tester.pump();
      expect(
        find.descendant(
          of: find.byType(SignInSheet),
          matching: find.byType(AppSpinner),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(AccountTile),
          matching: find.byType(AppSpinner),
        ),
        findsNothing,
      );

      second.complete(left(const ServerFailure('No luck here')));
      await tester.pumpAndSettle();
      // In the sheet, as it covers a snack bar.
      expect(
        find.descendant(
          of: find.byType(SignInSheet),
          matching: find.text('No luck here'),
        ),
        findsOneWidget,
      );
      expect(find.text('No luck here'), findsOneWidget);
    });

    testWidgets('can close the banner, and still sign in', (tester) async {
      await launch(tester);
      await close(tester);
      expect(find.text(signIn), findsNothing);

      await tester.pageBack();
      await tester.pumpAndSettle();
      await openSettings(tester);
      expect(find.text(signIn), findsNothing);

      await tester.tapText('Sign in');
      expect(find.byType(SignInSheet), findsOneWidget);
      await tester.tap(
        find.descendant(
          of: find.byType(SignInSheet),
          matching: find.text('Continue with Google'),
        ),
      );
      await tester.pumpAndSettle();
      verify(() => app.auth.signInWithGoogle()).called(1);
    });

    testWidgets('sees a closed banner again on the third launch', (
      tester,
    ) async {
      await launch(tester);
      await close(tester);

      await launch(tester);
      expect(find.text(signIn), findsNothing);
      await launch(tester);
      expect(find.text(signIn), findsNothing);
      await launch(tester);
      expect(find.text(signIn), findsOneWidget);
    });

    testWidgets('swipes between banners and auto-advances every 5 seconds', (
      tester,
    ) async {
      app.phone.allowed = false;
      await app.addMeal(Guest.id, id: 'dinner', autoFrom: DateTime.now());
      await launch(tester);
      expect(find.text(signIn), findsOneWidget);
      expect(find.text(notifications), findsOneWidget);

      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      expect(find.text(notifications).hitTestable(), findsOneWidget);
    });
  });

  group('someone with an account', () {
    const session = SignedIn('1');

    testWidgets('hides the notifications banner when permission is granted', (
      tester,
    ) async {
      app.phone.allowed = true;
      await app.addMeal('1', autoFrom: DateTime.now());
      await launch(tester, session: session);

      expect(find.text(signIn), findsNothing);
      expect(find.text(notifications), findsNothing);
    });

    testWidgets('who marks by hand has nothing to be notified of', (
      tester,
    ) async {
      app.phone.allowed = false;
      await app.addMeal('1');
      await launch(tester, session: session);

      expect(find.text(notifications), findsNothing);
    });

    testWidgets('can turn on notifications from the banner', (tester) async {
      app.phone.allowed = false;
      await app.addMeal('1', autoFrom: DateTime.now());
      await app.addMeal('1', id: 'dinner', name: 'Dinner');
      await launch(tester, session: session);
      expect(find.text(signIn), findsNothing);
      expect(find.text(notifications), findsOneWidget);

      await tester.tapText('Turn on notifications');
      expect(app.phone.allowed, isTrue);
      expect(find.text(notifications), findsNothing);
      // Dinner is marked by hand, and stays that way.
      expect(await notifies(), [true, false]);
      expect(find.text('Different for each meal'), findsOneWidget);
      expect(app.phone.scheduled, isNotEmpty);
    });

    testWidgets('keeps the banner if the phone does not allow them', (
      tester,
    ) async {
      app.phone
        ..allowed = false
        ..agrees = false;
      await app.addMeal('1', autoFrom: DateTime.now());
      await launch(tester, session: session);

      await tester.tapText('Turn on notifications');
      await tester.tapText('Cancel');
      expect(find.text(notifications), findsOneWidget);
      expect(await notifies(), [false]);
    });

    testWidgets('is told if the phone blocks them', (tester) async {
      app.phone.allowed = false;
      await app.addMeal('1', autoFrom: DateTime.now(), notifies: true);
      await launch(tester, session: session);

      await tester.tapText('Turn on notifications');
      expect(app.phone.allowed, isTrue);
      expect(find.text(notifications), findsNothing);
    });

    testWidgets('can close the banner, whatever a guest closed', (
      tester,
    ) async {
      app.phone.allowed = false;
      await app.addMeal(Guest.id);
      await launch(tester);
      await close(tester);

      await app.addMeal('1', id: 'dinner', autoFrom: DateTime.now());
      await tester.pumpWidget(const SizedBox());
      await app.pump(tester, session: session);
      await tester.keepMeals(inAccount);
      await openSettings(tester);
      expect(find.text(notifications), findsOneWidget);
      await close(tester);
      expect(find.text(notifications), findsNothing);
      expect(find.text('Sign out'), findsOneWidget);
    });
  });
}
