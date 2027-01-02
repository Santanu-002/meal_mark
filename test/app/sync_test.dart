import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';

import '../features/sync/fake_sync_server.dart';
import '../features/sync/phone.dart' hide asha;
import 'test_app.dart';

void main() {
  late FakeSyncServer server;
  late TestApp app;

  Future<void> noInternet(String request) async =>
      throw const NetworkException();

  setUp(() async {
    app = TestApp();
    server = app.server;
    app.stored.add(asha);
    app.syncReturns(right(asha));
    await app.addMeal('1');
  });

  Future<void> openPage(WidgetTester tester) async {
    await app.pump(tester, session: const SignedIn('1'));
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.tapText('Sync and backup');
  }

  Future<void> goHome(WidgetTester tester) async {
    while (find.byTooltip('Settings').evaluate().isEmpty) {
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  }

  Future<void> turnOn(WidgetTester tester) async {
    await openPage(tester);
    await tester.tapText('Sync with my account');
  }

  Future<void> leave(WidgetTester tester) async {
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump();
  }

  Future<void> comeBack(WidgetTester tester) async {
    for (final state in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pumpAndSettle();
  }

  group('the page', () {
    testWidgets('turns sync on, and says what it did', (tester) async {
      await openPage(tester);
      expect(find.text('Sync now'), findsNothing);
      expect(find.text('How often'), findsNothing);

      await tester.tapText('Sync with my account');
      expect(find.text('Everything is synced'), findsOneWidget);
      expect(find.textContaining('Last synced today, '), findsOneWidget);
      expect(find.text('8 sent'), findsOneWidget);
      expect(server.rows, hasLength(8));

      await tester.tapText('Sync now');
      expect(find.text('Nothing new'), findsOneWidget);
    });

    testWidgets('stays off without internet, and says so', (tester) async {
      server.before = noInternet;
      await turnOn(tester);

      expect(find.text(const NetworkFailure().message), findsOneWidget);
      expect(find.text('Sync now'), findsNothing);
    });

    testWidgets('says why Sync now failed', (tester) async {
      await turnOn(tester);
      server.before = noInternet;
      await tester.tapText('Sync now');

      final message = find.text(const NetworkFailure().message);
      expect(
        find.descendant(of: find.byType(SnackBar), matching: message),
        findsOneWidget,
      );
      // Also in the list below.
      expect(message, findsNWidgets(2));
    });

    testWidgets('and the settings say what only the user can solve', (
      tester,
    ) async {
      await turnOn(tester);
      const update = UpgradeRequiredException('Please update the app');
      server.before = (_) async => throw update;
      await tester.tapText('Sync now');
      await tester.pageBack();
      await tester.pumpAndSettle(const Duration(seconds: 5));
      expect(find.text(update.message), findsOneWidget);

      server.before = null;
      await tester.tapText('Sync and backup');
      await tester.tapText('Sync now');
      await tester.pageBack();
      await tester.pumpAndSettle(const Duration(seconds: 5));
      expect(find.text(update.message), findsNothing);
      expect(find.textContaining('Last synced today, '), findsOneWidget);
    });

    testWidgets('syncs only by hand if the user wants', (tester) async {
      await turnOn(tester);
      await tester.tapText('After every change');
      await tester.tapText('Only when I tap Sync now');
      server.requests.clear();

      await app.addMeal('1', id: 'dinner', name: 'Dinner');
      await tester.pump(const Duration(minutes: 20));
      await tester.pumpAndSettle();
      expect(find.text('8 changes are waiting'), findsOneWidget);
      expect(server.requests, isEmpty);

      await tester.tapText('Sync now');
      expect(find.text('Everything is synced'), findsOneWidget);
      expect(server.rows, hasLength(16));
    });

    testWidgets('keeps the copy when it is turned off', (tester) async {
      await turnOn(tester);
      await tester.tapText('Sync with my account');
      server.requests.clear();
      await app.addMeal('1', id: 'dinner', name: 'Dinner');
      await tester.pump(const Duration(minutes: 20));

      expect(find.text('Sync now'), findsNothing);
      expect(server.requests, isEmpty);
      expect(server.rows, hasLength(8));

      // It goes on where it stopped.
      await tester.tapText('Sync with my account');
      expect(server.rows, hasLength(16));
    });

    testWidgets('shows a guest the sign-in banner, which stays', (
      tester,
    ) async {
      await app.addMeal(Guest.id, id: 'guest');
      await app.pump(tester, session: const Guest());
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Close'), findsOneWidget);
      await tester.tapText('Sync and backup');

      expect(find.text('Sync with my account'), findsNothing);
      expect(find.text('Back up your meals'), findsOneWidget);
      expect(find.byTooltip('Close'), findsNothing);

      // The settings below it have the same banner, and say nothing.
      final signIn = Completer<Either<AppFailure, Unit>>();
      when(() => app.auth.signInWithGoogle()).thenAnswer((_) => signIn.future);
      await tester.tap(find.text('Continue with Google'));
      await tester.pump();
      expect(find.byType(AppSpinner, skipOffstage: false), findsOneWidget);
      signIn.complete(left(const ServerFailure('No luck')));
      await tester.pumpAndSettle();
      expect(find.text('No luck'), findsOneWidget);
      await tester.pump(const Duration(seconds: 10));
      await tester.pumpAndSettle();
      expect(find.text('No luck'), findsNothing);
    });
  });

  group('meals here and others in the account', () {
    setUp(() async {
      final other = await Phone.create(server);
      addTearDown(other.database.close);
      await other.sync.saveSettings('asha', isOn: true);
      await other.meals.saveMeal(
        'asha',
        Meal(
          id: 'dinner',
          name: 'Dinner',
          icon: MealIcon.dinner,
          startsOn: DateTime.utc(2026),
        ),
      );
      await other.syncNow();
      app.closeSyncOffers();
    });

    Future<Set<String>> meals() async => {
      for (final meal in await app.database.select(app.database.meals).get())
        if (!meal.isArchived) meal.name,
    };

    const question = 'Which meals do you want to keep?';

    for (final (choice, name) in [(inAccount, 'Dinner'), (onPhone, 'Lunch')]) {
      testWidgets('become $name if they choose so', (tester) async {
        await turnOn(tester);
        expect(find.text(question), findsOneWidget);
        await tester.keepMeals(choice);
        await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();

        expect(find.text(question), findsNothing);
        expect(find.text('Everything is synced'), findsOneWidget);
        // The other one is gone on both sides.
        expect(await meals(), {name});
        expect(server.keysOf('meals'), {name.toLowerCase()});
      });
    }

    testWidgets('stay as they are if they do not choose', (tester) async {
      await turnOn(tester);
      await tester.closeSheet();

      expect(find.text(question), findsNothing);
      expect(await meals(), {'Lunch'});
      expect(server.keysOf('meals'), {'dinner'});
      expect(find.text('Sync now'), findsNothing);
    });

    testWidgets('need a choice, and a yes to deleting the others', (
      tester,
    ) async {
      await turnOn(tester);
      await tester.tapText('Continue');
      expect(find.text('Choose one to continue'), findsOneWidget);

      await tester.tapText(inAccount);
      await tester.tapText('Continue');
      expect(find.text('Replace what is on this phone?'), findsOneWidget);
      await tester.tapText('Cancel');
      expect(find.text(question), findsOneWidget);
      expect(await meals(), {'Lunch'});

      await tester.tapText(onPhone);
      await tester.tapText('Continue');
      expect(find.text('Replace your backup?'), findsOneWidget);
      expect(server.keysOf('meals'), {'dinner'});
    });

    testWidgets('are asked about after an earlier no, too', (tester) async {
      app.offerSync();
      await app.pump(tester, session: const SignedIn('1'));
      await tester.closeSheet();
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      await tester.tapText('Sync and backup');
      await tester.tapText('Sync with my account');

      expect(find.text(question), findsOneWidget);
    });
  });

  group('by itself', () {
    int pushes() => server.requests.where((name) => name == 'push').length;

    testWidgets('sends a change without keeping the user', (tester) async {
      await turnOn(tester);
      await goHome(tester);
      server
        ..requests.clear()
        ..before = (_) => Completer<void>().future;

      await tester.tap(find.byTooltip('Eaten'));
      await tester.pumpAndSettle();
      // The server never answers, and nobody has to notice.
      await tester.pump(const Duration(seconds: 5));
      expect(find.widgetWithText(AppStatusBadge, 'Eaten'), findsOneWidget);
      expect(server.requests, ['pull']);
    });

    testWidgets('sends several changes at once', (tester) async {
      await turnOn(tester);
      server.requests.clear();
      for (final name in ['Tea', 'Snack', 'Dinner']) {
        await app.addMeal('1', id: name, name: name);
        await tester.pump(const Duration(seconds: 1));
      }
      await tester.pump(const Duration(seconds: 5));

      expect(pushes(), 1);
      expect(server.rows, hasLength(32));
    });

    testWidgets('tries again, waiting longer each time', (tester) async {
      await turnOn(tester);
      server
        ..requests.clear()
        ..before = noInternet;
      await app.addMeal('1', id: 'dinner', name: 'Dinner');

      await tester.pump(const Duration(seconds: 4));
      await tester.pump();
      expect(server.requests, hasLength(1));
      expect(find.text(const NetworkFailure().message), findsOneWidget);
      expect(find.textContaining('trying again at'), findsOneWidget);
      // The user did not ask, so there is no message.
      expect(find.byType(SnackBar), findsNothing);

      await tester.pump(const Duration(seconds: 31));
      expect(server.requests, hasLength(2));
      await tester.pump(const Duration(seconds: 31));
      expect(server.requests, hasLength(2));
      server.before = null;
      await tester.pump(const Duration(seconds: 31));
      await tester.pumpAndSettle();
      expect(find.text('Everything is synced'), findsOneWidget);
      expect(find.textContaining('try 3'), findsOneWidget);
      expect(find.textContaining('trying again at'), findsNothing);
      expect(server.rows, hasLength(16));
    });

    testWidgets('sends at once when the app is left', (tester) async {
      await turnOn(tester);
      server.requests.clear();
      await app.addMeal('1', id: 'dinner', name: 'Dinner');
      await tester.pump();
      expect(server.requests, isEmpty);

      await leave(tester);
      await tester.pump(const Duration(milliseconds: 10));
      expect(server.rows, hasLength(16));
      await comeBack(tester);
    });

    testWidgets('gets news when the app opens again', (tester) async {
      await turnOn(tester);
      await leave(tester);
      server.requests.clear();
      await comeBack(tester);

      expect(server.requests, ['pull']);
    });

    testWidgets('sends what is waiting after a restart', (tester) async {
      await turnOn(tester);
      await app.addMeal('1', id: 'dinner', name: 'Dinner');
      await tester.pumpWidget(const SizedBox());

      await app.pump(tester, session: const SignedIn('1'));
      await tester.pump(const Duration(seconds: 1));
      expect(server.rows, hasLength(16));
    });

    testWidgets('sends the rest before signing out', (tester) async {
      await turnOn(tester);
      await app.addMeal('1', id: 'dinner', name: 'Dinner');
      await tester.pump();
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tapText('Sign out');

      expect(server.rows, hasLength(16));
      verify(() => app.auth.signOut()).called(1);
    });

    testWidgets('signs out even if the server does not answer', (tester) async {
      await turnOn(tester);
      server.before = (_) => Completer<void>().future;
      await app.addMeal('1', id: 'dinner', name: 'Dinner');
      await tester.pump();
      await tester.pageBack();
      await tester.pump(const Duration(seconds: 1));
      await tester.tap(find.text('Sign out'));
      await tester.pump(const Duration(seconds: 1));
      verifyNever(() => app.auth.signOut());

      await tester.pump(const Duration(seconds: 8));
      verify(() => app.auth.signOut()).called(1);
    });
  });
}
