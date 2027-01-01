import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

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

  /// The names of the meals that count, by who has them.
  Future<Set<(String, String)>> meals() async => {
    for (final meal in await app.database.select(app.database.meals).get())
      if (!meal.isArchived) (meal.ownerId, meal.name),
  };

  /// What the server has of the account's meals, without those deleted.
  Map<String, bool> mealsOnServer() => {
    for (final row in server.rows?.values ?? const Iterable.empty())
      if (row.kind == 'meals' && row.data != null)
        row.data!['name'] as String: row.data!['is_archived'] == 0,
  };

  void createApp() {
    app = TestApp(server: server);
    app.stored.add(asha);
    app.syncReturns(right(asha));
  }

  /// Opens the welcome page, where the user can sign in.
  Future<void> openWelcome(WidgetTester tester) async {
    final session = BehaviorSubject<UserSession>.seeded(const SignedOut());
    when(() => app.auth.signInWithGoogle()).thenAnswer((_) async {
      session.add(const SignedIn('1'));
      return right(unit);
    });
    await app.pump(tester, changes: session.stream);
  }

  /// Signs in there, while the server takes its time.
  Future<void> signInSlowly(WidgetTester tester) async {
    await tester.tap(find.text('Continue with Google'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  void expectWelcomeIsBusy(WidgetTester tester) {
    final buttons = tester.widgetList<AppButton>(find.byType(AppButton));
    expect(
      [for (final button in buttons) (button.label, button.isLoading)],
      [('Continue with Google', true), ('Skip for now', false)],
    );
    expect(buttons.last.onPressed, isNull);
  }

  final loading = find.byType(LinearProgressIndicator);
  final home = find.byTooltip('Settings');

  setUp(() => server = FakeSyncServer());

  group('someone who used the app on another phone', () {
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
      server.requests.clear();
      createApp();
    });

    testWidgets('sees how far it is, then their meals', (tester) async {
      server.pageSize = 4;
      var answer = Completer<void>();
      server.before = (_) => answer.future;
      await app.pump(tester, session: const SignedIn('1'), settle: false);
      await tester.pump();
      expect(find.text('Setting up your account…'), findsOneWidget);
      expect(tester.widget<LinearProgressIndicator>(loading).value, 0.1);

      final first = answer;
      answer = Completer();
      first.complete();
      await tester.pump();
      await tester.pump();
      expect(find.text('Getting your meals back…'), findsOneWidget);
      expect(
        tester.widget<LinearProgressIndicator>(loading).value,
        closeTo(0.425, 0.001),
      );

      answer.complete();
      await tester.pumpAndSettle();
      expect(home, findsOneWidget);
      expect(find.text('Dinner'), findsOneWidget);
      // They were asked all of this on the other phone.
      expect(find.text('Mark meals automatically?'), findsNothing);
      expect(find.text('Keep your meals in your account?'), findsNothing);
    });

    testWidgets('sees that only once it is clear that there are some', (
      tester,
    ) async {
      server.pageSize = 4;
      var answer = Completer<void>();
      server.before = (_) => answer.future;
      await openWelcome(tester);
      await signInSlowly(tester);
      expectWelcomeIsBusy(tester);

      final first = answer;
      answer = Completer();
      first.complete();
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Getting your meals back…'), findsOneWidget);

      answer.complete();
      await tester.pumpAndSettle();
      expect(home, findsOneWidget);
      expect(find.text('Dinner'), findsOneWidget);
    });

    testWidgets('can try again without internet', (tester) async {
      server.before = (_) async => throw const NetworkException();
      await app.pump(tester, session: const SignedIn('1'));
      expect(find.text(const NetworkFailure().message), findsOneWidget);
      expect(home, findsNothing);

      server.before = null;
      await tester.tapText('Try again');
      expect(find.text('Dinner'), findsOneWidget);
    });

    testWidgets('can try again if signing in on the welcome page cannot get '
        'them', (tester) async {
      server.before = (_) async => throw const NetworkException();
      await openWelcome(tester);

      await tester.tapText('Continue with Google');
      expect(find.text(const NetworkFailure().message), findsOneWidget);
      // The survey would start over, as if they had no meals.
      expect(find.text('Which meals do you take?'), findsNothing);

      server.before = null;
      await tester.tapText('Try again');
      expect(home, findsOneWidget);
      expect(find.text('Dinner'), findsOneWidget);
    });

    testWidgets('is not asked again the next time', (tester) async {
      await app.pump(tester, session: const SignedIn('1'));
      await tester.pumpWidget(const SizedBox());
      server.before = (_) async => throw const NetworkException();

      await app.pump(tester, session: const SignedIn('1'), settle: false);
      expect(home, findsOneWidget);
      await tester.pumpAndSettle();
      expect(find.text('Dinner'), findsOneWidget);
    });

    testWidgets('can use those instead of what they did as a guest', (
      tester,
    ) async {
      await app.addMeal(Guest.id);
      await app.pump(tester, session: const SignedIn('1'));
      expect(find.text('Which meals do you want to keep?'), findsOneWidget);
      expect(find.text('Use a different account'), findsOneWidget);
      expect(home, findsNothing);
      expect(await meals(), {('1', 'Dinner'), (Guest.id, 'Lunch')});

      await tester.keepMeals(inAccount);
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      expect(home, findsOneWidget);
      expect(find.text('Dinner'), findsOneWidget);
      expect(find.text('Lunch'), findsNothing);
      expect(await meals(), {('1', 'Dinner')});
      expect(mealsOnServer(), {'Dinner': true});
    });

    testWidgets('or goes on with what they did as a guest', (tester) async {
      await app.addMeal(Guest.id);
      await app.pump(tester, session: const SignedIn('1'));

      await tester.keepMeals(onPhone);
      expect(find.text('Lunch'), findsOneWidget);
      expect(await meals(), {('1', 'Lunch')});

      // The other phone gets the same.
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      expect(mealsOnServer(), {'Lunch': true});
    });

    testWidgets('loses nothing before they have chosen and confirmed', (
      tester,
    ) async {
      await app.addMeal(Guest.id);
      await app.pump(tester, session: const SignedIn('1'));

      await tester.tapText('Continue');
      expect(find.text('Choose one to continue'), findsOneWidget);

      for (final (option, question) in [
        (inAccount, 'Replace what is on this phone?'),
        (onPhone, 'Replace your backup?'),
      ]) {
        await tester.tapText(option);
        expect(find.text('Choose one to continue'), findsNothing);
        await tester.tapText('Continue');
        expect(find.text(question), findsOneWidget);
        await tester.tapText('Cancel');
        expect(find.text(question), findsNothing);
      }
      expect(home, findsNothing);
      expect(await meals(), {('1', 'Dinner'), (Guest.id, 'Lunch')});
      expect(mealsOnServer(), {'Dinner': true});
    });

    testWidgets('can switch to a different account from the conflict screen', (
      tester,
    ) async {
      when(() => app.auth.signInWithGoogle())
          .thenAnswer((_) async => right(unit));
      await app.addMeal(Guest.id);
      await app.pump(tester, session: const SignedIn('1'));

      await tester.tap(find.text('Use a different account'));
      await tester.pumpAndSettle();
      verifyInOrder([
        () => app.auth.signOut(),
        () => app.auth.signInWithGoogle(),
      ]);
    });
  });

  group('someone new', () {
    setUp(createApp);

    testWidgets('goes straight from the welcome page to the survey', (
      tester,
    ) async {
      app
        ..stored.add(null)
        ..syncReturns(right(newUser));
      final answer = Completer<void>();
      server.before = (_) => answer.future;
      await openWelcome(tester);
      await signInSlowly(tester);
      expectWelcomeIsBusy(tester);

      answer.complete();
      for (var frame = 0; frame < 60; frame++) {
        await tester.pump(const Duration(milliseconds: 16));
        expect(find.text('Setting up your account…'), findsNothing);
        expect(find.text('Getting your meals back…'), findsNothing);
      }
      await tester.pumpAndSettle();
      expect(find.text('What should we call you?'), findsOneWidget);
    });

    testWidgets('sets everything up, and it is synced', (tester) async {
      app
        ..stored.add(null)
        ..syncReturns(right(newUser));
      when(() => app.profiles.saveName('1', any())).thenAnswer((_) async {
        app.syncReturns(right(asha));
        app.stored.add(asha);
      });
      await app.pump(tester, session: const SignedIn('1', googleName: 'Asha'));
      await tester.tapText('Continue');
      await tester.tapText('Lunch');
      await tester.tapText('Continue');
      await tester.tapText('Skip');
      await tester.tapText('By hand');
      await tester.tapText('Continue');
      await tester.tapText('Finish');
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      expect(home, findsOneWidget);
      expect(mealsOnServer(), {'Lunch': true});
      expect(find.text('Keep your meals in your account?'), findsNothing);
    });

    testWidgets('keeps what they did as a guest', (tester) async {
      app.offerSync();
      await app.addMeal(Guest.id);
      await app.pump(tester, session: const SignedIn('1'));

      expect(find.text('Lunch'), findsOneWidget);
      expect(find.text('Which meals do you want to keep?'), findsNothing);
      expect(await meals(), {('1', 'Lunch')});
      // Nothing is sent before they agree.
      expect(server.rows, isNull);

      await tester.tapText('Turn on sync');
      expect(find.text('Which meals do you want to keep?'), findsNothing);
      expect(find.text('Keep your meals in your account?'), findsNothing);
      expect(mealsOnServer(), {'Lunch': true});
    });

    testWidgets('is not asked again after saying no', (tester) async {
      app.offerSync();
      await app.addMeal('1');
      await app.pump(tester, session: const SignedIn('1'));
      expect(find.text('Keep your meals in your account?'), findsOneWidget);
      await tester.closeSheet();

      expect(find.text('Keep your meals in your account?'), findsNothing);
      await tester.pump(const Duration(minutes: 1));
      expect(server.requests, isEmpty);
    });
  });
}
