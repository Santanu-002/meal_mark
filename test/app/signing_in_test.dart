import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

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

    testWidgets('can try again without internet', (tester) async {
      server.before = (_) async => throw const NetworkException();
      await app.pump(tester, session: const SignedIn('1'));
      expect(find.text(const NetworkFailure().message), findsOneWidget);
      expect(home, findsNothing);

      server.before = null;
      await tester.tapText('Try again');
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

    testWidgets('keeps those over what they did as a guest', (tester) async {
      await app.addMeal(Guest.id);
      await app.pump(tester, session: const SignedIn('1'));
      expect(find.text('Dinner'), findsOneWidget);
      expect(find.text('Lunch'), findsNothing);
      expect(await meals(), {('1', 'Dinner'), (Guest.id, 'Lunch')});

      await tester.tapText('Keep this account’s meals');
      await tester.tapText('Keep this account’s meals');
      await tester.pump(const Duration(seconds: 5));
      expect(await meals(), {('1', 'Dinner')});
      expect(mealsOnServer(), {'Dinner': true});
    });

    testWidgets('or goes on with what they did as a guest', (tester) async {
      await app.addMeal(Guest.id);
      await app.pump(tester, session: const SignedIn('1'));

      await tester.tapText('Use the earlier meals');
      await tester.tapText('Use the earlier meals');
      expect(find.text('Lunch'), findsOneWidget);
      expect(await meals(), {('1', 'Lunch')});

      // The other phone gets the same.
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      expect(mealsOnServer(), {'Lunch': true});
    });
  });

  group('someone new', () {
    setUp(createApp);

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
      await app.addMeal(Guest.id);
      await app.pump(tester, session: const SignedIn('1'));

      expect(find.text('Lunch'), findsOneWidget);
      expect(
        find.text('You have meals from before you signed in'),
        findsNothing,
      );
      expect(await meals(), {('1', 'Lunch')});
      // Nothing is sent before they agree.
      expect(server.rows, isNull);

      await tester.tapText('Turn on sync');
      expect(find.text('Which meals do you want to use?'), findsNothing);
      expect(find.text('Keep your meals in your account?'), findsNothing);
      expect(mealsOnServer(), {'Lunch': true});
    });

    testWidgets('is not asked again after saying no', (tester) async {
      await app.addMeal('1');
      await app.pump(tester, session: const SignedIn('1'));
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();

      expect(find.text('Keep your meals in your account?'), findsNothing);
      await tester.pump(const Duration(minutes: 1));
      expect(server.requests, isEmpty);
    });
  });
}
