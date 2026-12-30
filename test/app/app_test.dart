import 'dart:async';

import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meal_mark/app/app.dart';
import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/domain/repositories/auth_repository.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_di_providers.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';
import 'package:meal_mark/features/profile/domain/repositories/profile_repository.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_di_providers.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockProfileRepository extends Mock implements ProfileRepository {}

void main() {
  const newUser = Profile(id: '1');
  const asha = Profile(id: '1', displayName: 'Asha');
  late MockAuthRepository auth;
  late MockProfileRepository profiles;

  /// The profile on the device.
  late BehaviorSubject<Profile?> stored;
  late AppDatabase database;

  setUpAll(() => registerFallbackValue(Future<void>.value()));

  setUp(() {
    auth = MockAuthRepository();
    profiles = MockProfileRepository();
    stored = BehaviorSubject();
    addTearDown(stored.close);
    SharedPreferences.setMockInitialValues({});
    database = AppDatabase(
      DatabaseConnection(
        NativeDatabase.memory(),
        closeStreamsSynchronously: true,
      ),
    );
    addTearDown(database.close);
    when(() => profiles.watch('1')).thenAnswer((_) => stored.stream);
    when(() => auth.signOut()).thenAnswer((_) async => right(unit));
  });

  void syncReturns(Result<Profile> result) =>
      when(() => profiles.sync('1', cancelled: any(named: 'cancelled')))
          .thenAnswer((_) async {
            result.match((_) {}, stored.add);
            return result.map((_) => unit);
          });

  /// Finishes the survey for [ownerId].
  Future<void> addMeal(String ownerId, {String id = 'lunch'}) =>
      MealLocalDataSource(database).saveMeal(
        ownerId,
        Meal(
          id: id,
          name: 'Lunch',
          icon: MealIcon.lunch,
          startsOn: DateTime.utc(2026),
        ),
      );

  Future<void> pumpApp(
    WidgetTester tester, {
    UserSession session = const SignedOut(),
    Stream<UserSession>? changes,
    bool settle = true,
  }) async {
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    when(() => auth.session).thenReturn(session);
    when(() => auth.watchSession())
        .thenAnswer((_) => changes ?? Stream.value(session));
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        authRepositoryProvider.overrideWithValue(auth),
        profileRepositoryProvider.overrideWithValue(profiles),
        appDatabaseProvider.overrideWithValue(database),
        sharedPreferencesProvider.overrideWithValue(
          await SharedPreferences.getInstance(),
        ),
      ],
    );
    addTearDown(container.dispose);
    // Startup waits for this behind the splash screen.
    await container.listen(profileProvider.future, (_, _) {}).read();
    await container.listen(mealsProvider.future, (_, _) {}).read();

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MealMarkApp(),
      ),
    );
    if (settle) await tester.pumpAndSettle();
  }

  group('signed out', () {
    testWidgets('shows why sign-in failed', (tester) async {
      when(() => auth.signInWithGoogle())
          .thenAnswer((_) async => left(const ServerFailure('No luck')));
      await pumpApp(tester);

      await tester.tap(find.text('Continue with Google'));
      await tester.pumpAndSettle();

      expect(find.text('No luck'), findsOneWidget);
    });

    testWidgets('can skip sign-in, and return to it', (tester) async {
      await addMeal(Guest.id);
      when(() => auth.setGuest(isGuest: any(named: 'isGuest')))
          .thenAnswer((call) async {
            final isGuest = call.namedArguments[#isGuest] as bool;
            when(() => auth.session)
                .thenReturn(isGuest ? const Guest() : const SignedOut());
          });
      await pumpApp(tester);

      await tester.tap(find.text('Skip for now'));
      await tester.pumpAndSettle();
      expect(find.text('Hello!'), findsOneWidget);
      verify(() => auth.setGuest(isGuest: true)).called(1);

      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sign in'));
      await tester.pumpAndSettle();
      expect(find.text('Continue with Google'), findsOneWidget);
      verify(() => auth.setGuest(isGuest: false)).called(1);
    });

    testWidgets('remembers a guest', (tester) async {
      await addMeal(Guest.id);
      await pumpApp(tester, session: const Guest());

      expect(find.text('Hello!'), findsOneWidget);
    });
  });

  group('registering', () {
    setUp(() {
      stored.add(null);
      syncReturns(right(newUser));
    });

    testWidgets('suggests the Google name and works offline', (tester) async {
      when(() => profiles.saveName('1', 'Asha Roy')).thenAnswer(
        (_) async => stored.add(newUser.copyWith(displayName: 'Asha Roy')),
      );
      await pumpApp(
        tester,
        session: const SignedIn('1', googleName: 'Asha Roy'),
      );

      syncReturns(left(const NetworkFailure()));
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.text('Which meals do you take?'), findsOneWidget);
    });

    testWidgets('rejects a name the API counts as too long', (tester) async {
      await pumpApp(tester, session: const SignedIn('1'));

      // Two characters each for the API, but one on screen.
      await tester.enterText(find.byType(TextFormField), '\u0915\u093F' * 30);
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.text('Enter a shorter name'), findsOneWidget);
      verifyNever(() => profiles.saveName(any(), any()));
    });

    testWidgets('requires a name', (tester) async {
      await pumpApp(
        tester,
        session: const SignedIn('1', googleName: 'Asha Roy'),
      );

      await tester.enterText(find.byType(TextFormField), '   ');
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.text('Enter a name to continue'), findsOneWidget);
    });
  });

  group('registered', () {
    setUp(() => addMeal('1'));

    testWidgets('opens on the first frame, without loading', (tester) async {
      stored.add(asha);
      syncReturns(left(const NetworkFailure()));
      await pumpApp(
        tester,
        session: const SignedIn('1', googleName: 'Asha Roy'),
        settle: false,
      );

      expect(find.text('Hello, Asha!'), findsOneWidget);
      await tester.pumpAndSettle();
    });

    testWidgets('opens offline and can sign out', (tester) async {
      stored.add(asha);
      syncReturns(left(const NetworkFailure()));
      await pumpApp(
        tester,
        session: const SignedIn('1', googleName: 'Asha Roy'),
      );

      expect(find.text('Hello, Asha!'), findsOneWidget);
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sign out'));
      verify(() => auth.signOut()).called(1);
    });

    testWidgets('can retry the first sync of a second account', (tester) async {
      final sessions = StreamController<UserSession>();
      addTearDown(sessions.close);
      stored.add(asha);
      syncReturns(right(asha));
      when(() => profiles.watch('2')).thenAnswer((_) => Stream.value(null));
      when(() => profiles.sync('2', cancelled: any(named: 'cancelled')))
          .thenAnswer((_) async => left(const NetworkFailure()));
      await pumpApp(
        tester,
        session: const SignedIn('1'),
        changes: sessions.stream,
      );
      expect(find.text('Hello, Asha!'), findsOneWidget);

      sessions.add(const SignedOut());
      await tester.pumpAndSettle();
      expect(find.text('Continue with Google'), findsOneWidget);

      sessions.add(const SignedIn('2'));
      await tester.pumpAndSettle();
      expect(find.text(const NetworkFailure().message), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('stops an old sync when the user signs out', (tester) async {
      final sessions = StreamController<UserSession>();
      addTearDown(sessions.close);
      stored.add(asha);
      var isCancelled = false;
      when(() => profiles.sync('1', cancelled: any(named: 'cancelled')))
          .thenAnswer((call) async {
            await (call.namedArguments[#cancelled] as Future<void>);
            isCancelled = true;
            return left(const NetworkFailure());
          });
      await pumpApp(
        tester,
        session: const SignedIn('1'),
        changes: sessions.stream,
      );
      expect(isCancelled, isFalse);

      sessions.add(const SignedOut());
      await tester.pumpAndSettle();
      expect(isCancelled, isTrue);
    });

    testWidgets('can retry the first sync on a new device', (tester) async {
      stored.add(null);
      syncReturns(left(const NetworkFailure()));
      await pumpApp(
        tester,
        session: const SignedIn('1', googleName: 'Asha Roy'),
      );
      expect(find.text(const NetworkFailure().message), findsOneWidget);

      syncReturns(right(asha));
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();

      expect(find.text('Hello, Asha!'), findsOneWidget);
    });
  });

  group('the survey', () {
    testWidgets('sets up meals and providers, then marks one', (tester) async {
      await pumpApp(tester, session: const Guest());

      await tester.tap(find.text('Continue'));
      await tester.pump();
      expect(find.text('Add at least one meal to continue'), findsOneWidget);

      await tester.tap(find.widgetWithText(ActionChip, 'Lunch'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(find.text('Skip'), findsOneWidget);

      await tester.tap(find.text('Add a provider'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField), 'Sharma Tiffin');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Finish'));
      await tester.pumpAndSettle();

      expect(find.text('Hello!'), findsOneWidget);
      expect(find.text('1:00 PM · Sharma Tiffin'), findsOneWidget);

      await tester.tap(find.byTooltip('Eaten'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(AppStatusBadge, 'Eaten'), findsOneWidget);
    });

    testWidgets('continues where it stopped', (tester) async {
      await pumpApp(tester, session: const Guest());
      await tester.tap(find.text('Dinner'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      await tester.pumpWidget(const SizedBox());
      await pumpApp(tester, session: const Guest());
      expect(find.text('Who are they from?'), findsOneWidget);

      await tester.tap(find.text('Back'));
      await tester.pumpAndSettle();
      expect(find.text('Dinner'), findsOneWidget);
    });
  });

  testWidgets('a provider is added and removed on its own page', (
    tester,
  ) async {
    await addMeal(Guest.id);
    await pumpApp(tester, session: const Guest());
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Providers'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add a provider'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Sharma Tiffin');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Lunch'), findsOneWidget);

    await tester.tap(find.text('Sharma Tiffin'));
    await tester.pumpAndSettle();
    expect(find.text('Edit provider'), findsOneWidget);
    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove').last);
    await tester.pumpAndSettle();
    expect(find.text('Sharma Tiffin'), findsNothing);
    expect(find.text('Add a provider'), findsOneWidget);
  });

  testWidgets('unmarking keeps the history, with a reason', (tester) async {
    await addMeal(Guest.id);
    await pumpApp(tester, session: const Guest());
    await tester.tap(find.byTooltip('Eaten'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lunch'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Not marked'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ate outside'));
    await tester.pumpAndSettle();

    expect(find.text('Unmarked by you'), findsOneWidget);
    expect(find.text('Marked by you'), findsOneWidget);
    expect(find.textContaining('· Ate outside'), findsOneWidget);
  });

  testWidgets('a guest who signs in keeps their meals', (tester) async {
    await addMeal(Guest.id);
    stored.add(asha);
    syncReturns(right(asha));
    await pumpApp(tester, session: const SignedIn('1'));

    expect(find.text('Hello, Asha!'), findsOneWidget);
    expect(find.text('Lunch'), findsOneWidget);
  });

  testWidgets('asks which meals to use when both have some', (tester) async {
    await addMeal('1');
    await addMeal(Guest.id, id: 'guest lunch');
    stored.add(asha);
    syncReturns(right(asha));
    await pumpApp(tester, session: const SignedIn('1'));

    await tester.tap(find.text('Keep this account’s meals'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Keep this account’s meals').last);
    await tester.pumpAndSettle();
    expect(find.text('Keep this account’s meals'), findsNothing);
  });
}
