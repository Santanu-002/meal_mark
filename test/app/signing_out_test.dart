import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';

import 'test_app.dart';

/// What is on the phone stays in use without the account.
void main() {
  late TestApp app;
  late BehaviorSubject<UserSession> session;
  final home = find.byTooltip('Settings');

  setUp(() {
    app = TestApp();
    app.stored.add(asha);
    app.syncReturns(right(asha));
    session = BehaviorSubject.seeded(const SignedIn('1'));
    when(() => app.auth.signOut()).thenAnswer((_) async {
      session.add(const Guest());
      return right(unit);
    });
  });

  Future<void> start(WidgetTester tester) =>
      app.pump(tester, session: session.value, changes: session.stream);

  Future<Set<String>> ownersOfMeals() async => {
    for (final meal in await app.database.select(app.database.meals).get())
      meal.ownerId,
  };

  testWidgets('finishes if the user leaves the page meanwhile', (tester) async {
    await app.addMeal('1');
    await app.database.customStatement(
      "INSERT INTO sync_accounts (owner_id, is_on, frequency) VALUES ('1', 1, 'everyChange')",
    );
    // The server does not answer.
    app.server.before = (_) => Completer<void>().future;
    await start(tester);
    await app.addMeal('1', id: 'dinner', name: 'Dinner');
    await tester.tap(home);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Sign out'));
    await tester.tap(find.text('Sign out'));
    await tester.pump();
    await tester.pageBack();
    for (var frame = 0; frame < 10; frame++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(home, findsOneWidget);
    await tester.pump(const Duration(seconds: 8));
    await tester.pumpAndSettle();

    verify(() => app.auth.signOut()).called(1);
    expect(find.text('Lunch'), findsOneWidget);
    expect(await ownersOfMeals(), {Guest.id});

    // Nothing is stuck.
    await tester.tap(home);
    await tester.pumpAndSettle();
    expect(find.text('Sign in'), findsWidgets);
  });

  testWidgets('stops and says so if the meals cannot come along', (
    tester,
  ) async {
    await app.addMeal('1');
    await start(tester);
    await app.database.customStatement(
      'CREATE TEMP TRIGGER full BEFORE UPDATE OF owner_id ON meals '
      "BEGIN SELECT RAISE(ABORT, 'The disk is full'); END",
    );
    await tester.tap(home);
    await tester.pumpAndSettle();
    await tester.tapText('Sign out');

    expect(find.text(AppStrings.somethingWentWrong), findsOneWidget);
    verifyNever(() => app.auth.signOut());
    expect(await ownersOfMeals(), {'1'});
  });

  testWidgets('by the server leaves the meals to a guest', (tester) async {
    await app.addMeal('1');
    await start(tester);

    session.add(const Guest());
    await tester.pumpAndSettle();

    expect(find.text('Lunch'), findsOneWidget);
    expect(await ownersOfMeals(), {Guest.id});
  });

  testWidgets('is possible while the account cannot be opened', (tester) async {
    app.server.before = (_) async => throw const NetworkException();
    await app.addMeal(Guest.id);
    await start(tester);
    expect(find.text(const NetworkFailure().message), findsOneWidget);

    await tester.tapText('Continue without an account');
    expect(home, findsOneWidget);
    expect(find.text('Lunch'), findsOneWidget);
  });
}
