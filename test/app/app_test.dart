import 'dart:async';
import 'dart:convert';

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
import 'package:meal_mark/app/bootstrap/app_bootstrap.dart';
import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/domain/repositories/auth_repository.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_di_providers.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/screens/day_screen.dart';
import 'package:meal_mark/features/meals/presentation/widgets/calendar_day.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';
import 'package:meal_mark/features/profile/domain/repositories/profile_repository.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_di_providers.dart';
import 'package:meal_mark/features/survey/data/models/survey_draft_model.dart';
import 'package:meal_mark/features/payments/presentation/widgets/menu_sheet.dart';
import 'package:meal_mark/features/survey/domain/entities/survey_draft.dart';

import 'fake_notification_service.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockProfileRepository extends Mock implements ProfileRepository {}

void main() {
  late FakeNotificationService phone;
  const newUser = Profile(id: '1');
  const asha = Profile(id: '1', displayName: 'Asha');
  const ravi = Profile(id: Guest.id, displayName: 'Ravi');
  late MockAuthRepository auth;
  late MockProfileRepository profiles;

  /// The profile on the device.
  late BehaviorSubject<Profile?> stored;
  late BehaviorSubject<Profile?> storedGuest;
  late AppDatabase database;

  setUpAll(() => registerFallbackValue(Future<void>.value()));

  setUp(() {
    phone = FakeNotificationService();
    auth = MockAuthRepository();
    profiles = MockProfileRepository();
    stored = BehaviorSubject();
    addTearDown(stored.close);
    storedGuest = BehaviorSubject.seeded(ravi);
    addTearDown(storedGuest.close);
    SharedPreferences.setMockInitialValues({});
    database = AppDatabase(
      DatabaseConnection(
        NativeDatabase.memory(),
        closeStreamsSynchronously: true,
      ),
    );
    addTearDown(database.close);
    // Cancelling the subject itself never finishes under the fake clock.
    when(() => profiles.watch(Guest.id)).thenAnswer(
      (_) => Stream.multi((controller) {
        final subscription = storedGuest.listen(controller.add);
        controller.onCancel = () => unawaited(subscription.cancel());
      }),
    );
    when(() => profiles.saveName(Guest.id, any())).thenAnswer(
      (call) async => storedGuest.add(
        ravi.copyWith(displayName: call.positionalArguments[1] as String),
      ),
    );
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
  Future<void> addMeal(
    String ownerId, {
    String id = 'lunch',
    DateTime? autoFrom,
    bool notifies = false,
    String? vendorId,
  }) => MealLocalDataSource(database).saveMeal(
    ownerId,
    Meal(
      id: id,
      name: 'Lunch',
      icon: MealIcon.lunch,
      startsOn: DateTime.utc(2026),
      autoFrom: autoFrom,
      notifiesWhenMarked: notifies,
    ).withVendor(vendorId),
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
        notificationServiceProvider.overrideWithValue(phone),
        sharedPreferencesProvider.overrideWithValue(
          await SharedPreferences.getInstance(),
        ),
      ],
    );
    addTearDown(container.dispose);
    // Startup waits for this behind the splash screen.
    var isLoaded = false;
    final loading = AppBootstrap.loadFirstScreen(container)
        .whenComplete(() => isLoaded = true);
    // Riverpod updates providers with a timer, and the clock here is fake.
    while (!isLoaded) {
      await tester.pump(const Duration(milliseconds: 1));
    }
    await loading;

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MealMarkApp(),
      ),
    );
    if (settle) await tester.pumpAndSettle();
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text).last);
    await tester.pump();
    await tester.tap(find.text(text).last);
    await tester.pumpAndSettle();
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
      expect(find.byTooltip('Settings'), findsOneWidget);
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

      expect(find.byTooltip('Settings'), findsOneWidget);
    });
  });

  group('registering', () {
    setUp(() {
      stored.add(null);
      syncReturns(right(newUser));
      storedGuest.add(null);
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

      await tapText(tester, 'Back');
      expect(find.widgetWithText(TextFormField, 'Asha Roy'), findsOneWidget);
    });

    testWidgets('suggests the name given as a guest', (tester) async {
      storedGuest.add(ravi);
      await pumpApp(
        tester,
        session: const SignedIn('1', googleName: 'Asha Roy'),
      );

      expect(find.widgetWithText(TextFormField, 'Ravi'), findsOneWidget);
    });

    testWidgets('asks only for a name if meals are set up', (tester) async {
      await addMeal('1');
      storedGuest.add(ravi);
      when(() => profiles.saveName('1', 'Ravi')).thenAnswer((_) async {
        syncReturns(right(asha));
        stored.add(asha);
      });
      await pumpApp(tester, session: const SignedIn('1'));

      expect(find.text('Sign out'), findsNothing);
      await tapText(tester, 'Continue');
      expect(find.byTooltip('Settings'), findsOneWidget);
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

      expect(find.byTooltip('Settings'), findsOneWidget);
      await tester.pumpAndSettle();
    });

    testWidgets('opens offline and can sign out', (tester) async {
      stored.add(asha);
      syncReturns(left(const NetworkFailure()));
      await pumpApp(
        tester,
        session: const SignedIn('1', googleName: 'Asha Roy'),
      );

      expect(find.byTooltip('Settings'), findsOneWidget);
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
      expect(find.byTooltip('Settings'), findsOneWidget);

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

      expect(find.byTooltip('Settings'), findsOneWidget);
    });
  });

  group('a guest', () {
    testWidgets('has to give a name in the survey', (tester) async {
      storedGuest.add(null);
      await pumpApp(tester, session: const Guest());
      expect(find.text('What should we call you?'), findsOneWidget);

      await tapText(tester, 'Continue');
      expect(find.text('Enter a name to continue'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), ' Meera ');
      await tapText(tester, 'Continue');
      expect(find.text('Which meals do you take?'), findsOneWidget);
      verify(() => profiles.saveName(Guest.id, 'Meera')).called(1);
    });

    testWidgets('from before names were asked gives only that', (tester) async {
      await addMeal(Guest.id);
      storedGuest.add(null);
      await pumpApp(tester, session: const Guest());

      await tester.enterText(find.byType(TextFormField), 'Meera');
      await tapText(tester, 'Continue');
      expect(find.byTooltip('Settings'), findsOneWidget);
    });

    testWidgets('can change their name in the settings', (tester) async {
      await addMeal(Guest.id);
      await pumpApp(tester, session: const Guest());
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      await tapText(tester, 'Ravi');

      await tester.enterText(find.byType(TextFormField), 'Ravi K');
      await tapText(tester, 'Save');
      expect(find.text('Ravi K'), findsOneWidget);
    });
  });

  group('the survey', () {
    testWidgets('sets up meals and providers, then marks one', (tester) async {
      await pumpApp(tester, session: const Guest());
      await tapText(tester, 'Continue');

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
      await tapText(tester, 'Continue');
      await tapText(tester, 'Just track meals');
      expect(find.text('Not set up yet'), findsNothing);
      await tapText(tester, 'Continue');

      expect(find.text('30 minutes after its time'), findsWidgets);
      await tapText(tester, 'By hand');
      expect(find.text('30 minutes after its time'), findsNothing);
      await tapText(tester, 'Finish');

      expect(find.byTooltip('Settings'), findsOneWidget);
      expect(find.text('1:00 PM · Sharma Tiffin'), findsOneWidget);
      expect(find.text('Track what you pay?'), findsNothing);

      await tester.tap(find.byTooltip('Eaten'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(AppStatusBadge, 'Eaten'), findsOneWidget);
    });

    testWidgets('asks about sync only with an account', (tester) async {
      stored.add(asha);
      syncReturns(right(asha));
      Future<void> finish({required bool syncs}) async {
        await tapText(tester, 'Lunch');
        await tapText(tester, 'Continue');
        await tapText(tester, 'Skip');
        await tapText(tester, 'By hand');
        await tapText(tester, 'Continue');
        final sync = find.widgetWithText(
          AppSwitchField,
          'Sync with my account',
        );
        expect(tester.widget<AppSwitchField>(sync).value, isTrue);
        if (!syncs) await tapText(tester, 'Sync with my account');
        await tapText(tester, 'Finish');
      }

      Future<Object?> saved(String ownerId) async {
        final preferences = await SharedPreferences.getInstance();
        final settings = preferences.getString('meal_settings_$ownerId')!;
        return (jsonDecode(settings) as Map)['syncs'];
      }

      await pumpApp(tester, session: const SignedIn('1'));
      await finish(syncs: true);
      expect(find.byTooltip('Settings'), findsOneWidget);
      expect(await saved('1'), isTrue);

      await database.delete(database.mealDays).go();
      await database.delete(database.meals).go();
      await tester.pumpWidget(const SizedBox());
      await pumpApp(tester, session: const SignedIn('1'));
      await finish(syncs: false);
      expect(await saved('1'), isFalse);
    });

    testWidgets('continues where it stopped', (tester) async {
      await pumpApp(tester, session: const Guest());
      await tapText(tester, 'Continue');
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

    testWidgets('plans automatic marking, with days off', (tester) async {
      await pumpApp(tester, session: const Guest());
      await tapText(tester, 'Continue');
      await tapText(tester, 'Lunch');
      expect(find.text('1 plate · 1:00 PM'), findsOneWidget);
      await tapText(tester, 'Continue');
      await tapText(tester, 'Skip');

      await tapText(tester, '30 minutes after its time');
      await tapText(tester, '1 hour after its time');
      await tapText(tester, 'Continue');
      expect(find.text('Know when a meal is marked'), findsOneWidget);
      await tapText(tester, 'Not now');

      await tapText(tester, 'Add days off');
      await tapText(tester, 'Save');
      expect(find.text('Choose a date'), findsNWidgets(2));
      // Without an end, there is no other date to pick.
      await tapText(tester, 'I don’t know when it ends');
      expect(find.text('Choose a date'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.calendar_month_rounded).last);
      await tester.pumpAndSettle();
      expect(find.byType(DatePickerDialog), findsNothing);
      await tapText(tester, 'I don’t know when it ends');
      // Only today.
      final dates = find.byIcon(Icons.calendar_month_rounded);
      for (final date in [dates.first, dates.last]) {
        await tester.tap(date);
        await tester.pumpAndSettle();
        await tapText(tester, 'OK');
      }
      await tapText(tester, 'Save');
      expect(find.text('All meals'), findsOneWidget);
      await tapText(tester, 'Finish');

      expect(find.text('Your meals are off'), findsOneWidget);
      expect(find.text('Mark meals automatically?'), findsNothing);
      await tapText(tester, 'I’m back');
      expect(find.text('Your meals are off'), findsNothing);
      final meal = await database.select(database.meals).getSingle();
      expect(meal.autoFrom, isNotNull);
      expect(meal.autoDelay, 60);
      expect(meal.notifiesWhenMarked, isFalse);
      expect(phone.scheduled, isEmpty);
    });
  });

  group('notifications', () {
    final notify = find.widgetWithText(
      AppSwitchField,
      'Notify me when it’s done',
    );
    bool isOn(WidgetTester tester) =>
        tester.widget<AppSwitchField>(notify).value;

    Future<void> openMarkingStep(WidgetTester tester) async {
      await pumpApp(tester, session: const Guest());
      await tapText(tester, 'Continue');
      await tapText(tester, 'Lunch');
      await tapText(tester, 'Continue');
      await tapText(tester, 'Skip');
    }

    /// Leaves the app and returns to it.
    Future<void> visitSettings(WidgetTester tester) async {
      for (final state in [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
        AppLifecycleState.hidden,
        AppLifecycleState.inactive,
        AppLifecycleState.resumed,
      ]) {
        tester.binding.handleAppLifecycleStateChanged(state);
      }
      await tester.pumpAndSettle();
    }

    testWidgets('are offered to those who leave them off', (tester) async {
      phone.allowed = false;
      await openMarkingStep(tester);
      expect(isOn(tester), isFalse);
      await tapText(tester, 'Continue');
      await tapText(tester, 'Turn on');
      expect(phone.allowed, isTrue);

      await tapText(tester, 'Finish');
      final meal = await database.select(database.meals).getSingle();
      expect(meal.notifiesWhenMarked, isTrue);
      final titles = phone.scheduled.values.map((n) => n.title).toSet();
      expect(titles, {
        'Lunch marked as eaten',
        'Open Meal Mark to keep marking your meals',
      });
    });

    testWidgets('are not offered again once they are on', (tester) async {
      await openMarkingStep(tester);
      await tester.tap(notify);
      await tester.pumpAndSettle();
      expect(isOn(tester), isTrue);

      await tapText(tester, 'Continue');
      expect(find.text('Know when a meal is marked'), findsNothing);
      expect(find.text('Add days off'), findsOneWidget);
    });

    testWidgets('go on with the survey if they are refused', (tester) async {
      phone
        ..allowed = false
        ..agrees = false;
      await openMarkingStep(tester);
      await tapText(tester, 'Continue');
      await tapText(tester, 'Turn on');
      await tapText(tester, 'Cancel');

      expect(phone.settingsOpened, 0);
      expect(find.text('Add days off'), findsOneWidget);
    });

    testWidgets('turn on after allowing them in the settings', (tester) async {
      phone
        ..allowed = false
        ..agrees = false;
      await openMarkingStep(tester);
      await tester.tap(notify);
      await tester.pumpAndSettle();
      expect(isOn(tester), isFalse);

      // Back without allowing them.
      await tapText(tester, 'Open settings');
      await visitSettings(tester);
      expect(isOn(tester), isFalse);

      await tester.tap(notify);
      await tester.pumpAndSettle();
      await tapText(tester, 'Open settings');
      phone.allowed = true;
      await visitSettings(tester);
      expect(phone.settingsOpened, 2);
      expect(isOn(tester), isTrue);

      // Blocked later.
      phone.allowed = false;
      await visitSettings(tester);
      expect(isOn(tester), isFalse);
    });

    testWidgets('stop when they are turned off for a meal', (tester) async {
      await addMeal(Guest.id, autoFrom: DateTime.now(), notifies: true);
      await pumpApp(tester, session: const Guest());
      expect(phone.scheduled, isNotEmpty);

      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      await tapText(tester, 'Meals');
      await tapText(tester, 'Lunch');
      await tester.ensureVisible(notify);
      await tester.tap(notify);
      await tester.pumpAndSettle();
      await tapText(tester, 'Save');
      expect(phone.scheduled, isEmpty);
    });

    testWidgets('open the day they are about', (tester) async {
      await addMeal(Guest.id, autoFrom: DateTime.now(), notifies: true);
      // This one opened the app.
      phone.openedNow.add('2026-12-30');
      await pumpApp(tester, session: const Guest());
      expect(find.byType(DayScreen), findsOneWidget);

      // The same day again, from another meal.
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(DayScreen), findsNothing);
      phone.openedNow.add('2026-12-30');
      await tester.pumpAndSettle();
      expect(find.byType(DayScreen), findsOneWidget);
    });
  });

  group('payments', () {
    Finder field(String label) => find.descendant(
      of: find.ancestor(
        of: find.text(label),
        matching: find.byType(LabeledField),
      ),
      matching: find.byType(TextFormField),
    );

    Future<void> addVendor() => MealLocalDataSource(database).saveVendor(
      Guest.id,
      const Vendor(id: 'sharma', name: 'Sharma', color: VendorColor.orange),
    );

    /// A lunch from a vendor that costs ₹80.
    Future<void> addPaidLunch(WidgetTester tester) async {
      await addVendor();
      await addMeal(Guest.id, vendorId: 'sharma');
      await pumpApp(tester, session: const Guest());
      await tapText(tester, 'I’ll mark them myself');
      await tapText(tester, 'Set up payments');
      await tester.enterText(field('Price of a plate'), '80');
      await tapText(tester, 'Save');
      expect(find.text('Choose an answer'), findsOneWidget);
      await tapText(tester, 'No, and I have old dues');
      await tester.enterText(field('How much do you owe today?'), '200');
      await tapText(tester, 'Save');
      await tapText(tester, '₹200 due');
      expect(find.text('Due now'), findsOneWidget);
    }

    Future<void> goHome(WidgetTester tester) async {
      while (find.byTooltip('Settings').evaluate().isEmpty) {
        await tester.pageBack();
        await tester.pumpAndSettle();
      }
    }

    testWidgets('are set up in the survey, one card each', (tester) async {
      await pumpApp(tester, session: const Guest());
      await tapText(tester, 'Continue');
      await tapText(tester, 'Lunch');
      await tapText(tester, 'Continue');
      for (final name in ['Sharma', 'Verma']) {
        await tapText(tester, 'Add a provider');
        await tester.enterText(find.byType(TextFormField), name);
        await tapText(tester, 'Save');
      }
      await tapText(tester, 'Continue');
      expect(find.text('Not set up yet'), findsNWidgets(2));
      expect(find.text('Skip'), findsOneWidget);

      await tapText(tester, 'Sharma');
      await tapText(tester, 'Per plate');
      await tapText(tester, 'Fixed amount');
      await tapText(tester, 'Not yet, I’ll pay in advance');
      await tapText(tester, 'Save');
      expect(find.text('Enter an amount'), findsOneWidget);
      await tester.enterText(field('Amount of each bill'), '2500');
      await tapText(tester, 'Save');
      expect(find.text('₹2,500 for each bill · Monthly'), findsOneWidget);

      await tapText(tester, 'Verma');
      await tapText(tester, 'Same as Sharma');
      expect(find.widgetWithText(TextFormField, '2500'), findsOneWidget);
      await tapText(tester, 'Yes, I paid in advance');
      await tester.enterText(field('How much did you pay?'), '3000');
      await tapText(tester, 'Save');
      expect(find.text('Choose a date'), findsNWidgets(2));
      for (final label in ['Paid on', 'For meals from']) {
        await tapText(tester, label);
        await tester.tap(
          find.descendant(
            of: find.ancestor(
              of: find.text(label),
              matching: find.byType(LabeledField),
            ),
            matching: find.byIcon(Icons.calendar_month_rounded),
          ),
        );
        await tester.pumpAndSettle();
        await tapText(tester, 'OK');
      }
      await tapText(tester, 'Save');
      await tapText(tester, 'Continue');
      await tapText(tester, 'By hand');
      await tapText(tester, 'Finish');

      expect(find.text('₹2,500 due'), findsOneWidget);
      expect(find.text('₹500 paid ahead'), findsOneWidget);
    });

    testWidgets('mark the past that was paid for, without days off', (
      tester,
    ) async {
      final today = DateTime.now().dateOnly;
      final from = today.plusDays(-9);
      Future<void> pickDate(Finder icon, DateTime date) async {
        await tester.tap(icon);
        await tester.pumpAndSettle();
        await tester.tap(find.byIcon(Icons.edit_outlined));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.descendant(
            of: find.byType(DatePickerDialog),
            matching: find.byType(TextField),
          ),
          '${date.month}/${date.day}/${date.year}',
        );
        await tapText(tester, 'OK');
      }

      await pumpApp(tester, session: const Guest());
      await tapText(tester, 'Continue');
      await tapText(tester, 'Lunch');
      await tapText(tester, 'Continue');
      await tapText(tester, 'Add a provider');
      await tester.enterText(find.byType(TextFormField), 'Sharma');
      await tapText(tester, 'Save');
      await tapText(tester, 'Continue');
      await tapText(tester, 'Sharma');
      await tester.enterText(field('Price of a plate'), '80');
      await tapText(tester, 'Yes, I paid in advance');
      await tester.enterText(field('How much did you pay?'), '3000');
      await tester.pumpAndSettle();
      final dates = find.byIcon(Icons.calendar_month_rounded);
      await tester.ensureVisible(dates.last);
      await tester.pumpAndSettle();
      await pickDate(dates.at(1), from);
      await pickDate(dates.at(2), from);
      expect(find.text('₹2,280 left today'), findsOneWidget);
      expect(find.textContaining('9 meals since'), findsOneWidget);
      await tapText(tester, 'Save');
      await tapText(tester, 'Continue');
      await tapText(tester, 'By hand');
      // Days off count for the past, also for someone who marks by hand.
      await tapText(tester, 'Continue');
      await tapText(tester, 'Add days off');
      await pickDate(dates.first, from);
      await pickDate(dates.last, from.plusDays(1));
      await tapText(tester, 'Save');
      await tapText(tester, 'Finish');

      expect(find.text('₹2,440 paid ahead'), findsOneWidget);
      final marks = await database.select(database.mealMarks).get();
      expect(marks, hasLength(7));
    });

    /// A survey left three days ago, right after what was paid that day.
    Future<void> resumeSurvey(
      WidgetTester tester, {
      required bool isAutomatic,
    }) async {
      final then = DateTime.now().dateOnly.plusDays(-3);
      final draft = SurveyDraft(
        step: SurveyStep.marking,
        isAutomatic: isAutomatic,
        meals: [
          Meal(
            id: 'lunch',
            name: 'Lunch',
            icon: MealIcon.lunch,
            startsOn: then,
          ).withVendor('sharma'),
        ],
        vendors: const [
          Vendor(id: 'sharma', name: 'Sharma', color: VendorColor.orange),
        ],
        payments: [
          PaymentSetup(
            vendorId: 'sharma',
            countFrom: then,
            billFrom: then,
            pricePaise: 8000,
            paid: PaidAnswer.paid,
            paidPaise: 300000,
            paidOn: then,
            useFrom: then,
          ),
        ],
      );
      SharedPreferences.setMockInitialValues({
        'survey_draft_${Guest.id}': jsonEncode(
          SurveyDraftModel.fromEntity(draft).toJson(),
        ),
      });
      await pumpApp(tester, session: const Guest());
      // The days since then may have been days off.
      await tapText(tester, 'Continue');
      if (isAutomatic) await tapText(tester, 'Not now');
      expect(find.text('Any days off?'), findsOneWidget);
      await tapText(tester, 'Finish');
    }

    testWidgets('mark the days since a survey was left', (tester) async {
      await resumeSurvey(tester, isAutomatic: false);
      expect(find.text('₹2,760 paid ahead'), findsOneWidget);
    });

    testWidgets('also count a meal from earlier today', (tester) async {
      await resumeSurvey(tester, isAutomatic: true);
      final meal = await database.select(database.meals).getSingle();
      expect(meal.autoFrom, DateUtils.dateOnly(DateTime.now()));
    });

    testWidgets('are offered once to those who set up before', (tester) async {
      await addMeal(Guest.id);
      await addVendor();
      await pumpApp(tester, session: const Guest());
      expect(find.text('Track what you pay?'), findsNothing);
      await tapText(tester, 'I’ll mark them myself');
      await tapText(tester, 'Just track meals');
      expect(find.text('Track what you pay?'), findsNothing);

      await tester.pumpWidget(const SizedBox());
      await pumpApp(tester, session: const Guest());
      expect(find.text('Track what you pay?'), findsNothing);
    });

    testWidgets('follow what is eaten and paid', (tester) async {
      await addPaidLunch(tester);
      await goHome(tester);
      expect(find.text('₹200 due'), findsOneWidget);
      await tester.tap(find.byTooltip('Eaten'));
      await tester.pumpAndSettle();
      expect(find.text('₹200 due · ₹80 on this bill'), findsOneWidget);

      await tapText(tester, '₹200 due · ₹80 on this bill');
      await tapText(tester, 'Add a payment');
      await tapText(tester, 'Save');
      expect(find.text('Enter an amount'), findsOneWidget);
      await tester.enterText(field('Amount'), '300');
      await tapText(tester, 'Save');
      expect(find.text('Nothing due'), findsOneWidget);
      expect(find.text('Paid ahead'), findsOneWidget);
      expect(find.text('₹20'), findsOneWidget);

      await tapText(tester, 'Payment');
      await tapText(tester, 'Remove');
      await tapText(tester, 'Remove');
      expect(find.text('Due now'), findsOneWidget);
    });

    testWidgets('clear an old due before later meals', (tester) async {
      await addPaidLunch(tester);
      await tapText(tester, 'Add a payment');
      await tester.enterText(field('Amount'), '3000');
      await tapText(tester, 'For meals from a certain date');
      await tester.tap(find.byIcon(Icons.calendar_month_rounded).last);
      await tester.pumpAndSettle();
      // The first of next month.
      await tester.tap(find.byTooltip('Next month'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('1').hitTestable());
      await tester.pumpAndSettle();
      await tapText(tester, 'OK');
      expect(find.text('Clear the ₹200 due first'), findsOneWidget);
      await tapText(tester, 'Save');

      expect(find.text('Nothing due'), findsOneWidget);
      expect(find.text('₹2,800'), findsWidgets);
    });

    testWidgets('count another price, and a skipped meal', (tester) async {
      await addPaidLunch(tester);
      await goHome(tester);
      await tester.tap(find.byTooltip('Eaten'));
      await tester.pumpAndSettle();
      await tapText(tester, 'Lunch');
      await tester.tap(find.byIcon(Icons.edit_rounded));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextFormField),
        ),
        '95.5',
      );
      await tapText(tester, 'Save');
      await tapText(tester, 'Update');
      await tapText(tester, 'Lunch');
      expect(find.textContaining('₹95.50 a plate'), findsOneWidget);

      await tapText(tester, 'Skipped');
      await tapText(tester, 'Still charged');
      await tapText(tester, 'Update');
      await tapText(tester, 'Lunch');
      expect(find.textContaining('· Still charged'), findsOneWidget);
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      expect(find.text('₹200 due · ₹95.50 on this bill'), findsOneWidget);
    });

    testWidgets('follow a weekly menu, and say what a late price changes', (
      tester,
    ) async {
      await addPaidLunch(tester);
      await goHome(tester);
      await tester.tap(find.byTooltip('Eaten'));
      await tester.pumpAndSettle();
      await tapText(tester, '₹200 due · ₹80 on this bill');

      Future<void> startToday() async {
        await tester.tap(
          find.byIcon(Icons.calendar_month_rounded).hitTestable().first,
        );
        await tester.pumpAndSettle();
        await tapText(tester, 'OK');
      }

      await tapText(tester, 'Add a menu');
      await startToday();
      await tapText(tester, 'Save');
      expect(find.text('Enter the price of at least one day'), findsOneWidget);
      final day = DateTime.now().weekday - 1;
      final fields = find.descendant(
        of: find.byType(MenuSheet),
        matching: find.byType(TextFormField),
      );
      await tester.ensureVisible(fields.at(day * 2));
      await tester.enterText(fields.at(day * 2), 'Rajma rice');
      await tester.enterText(fields.at(day * 2 + 1), '100');
      await tester.pumpAndSettle();
      expect(
        find.textContaining('This changes 1 meal you already had: ₹20 more'),
        findsOneWidget,
      );
      await tapText(tester, 'Save');
      expect(find.textContaining('1 day · From'), findsOneWidget);
      await goHome(tester);
      expect(find.text('₹200 due · ₹100 on this bill'), findsOneWidget);
      expect(find.textContaining('Rajma rice'), findsOneWidget);
    });

    testWidgets('have bills that can match the total of the provider', (
      tester,
    ) async {
      await addPaidLunch(tester);
      await goHome(tester);
      await tester.tap(find.byTooltip('Eaten'));
      await tester.pumpAndSettle();
      await tapText(tester, '₹200 due · ₹80 on this bill');
      await tapText(tester, 'Bills');
      await tapText(tester, '1 meal · ₹280 due');
      expect(find.text('So far'), findsOneWidget);
      expect(find.text('Old dues'), findsWidgets);

      await tapText(tester, 'Their total is different');
      await tester.enterText(field('Amount'), '300');
      await tester.pumpAndSettle();
      expect(find.textContaining('₹20 will be added'), findsOneWidget);
      await tapText(tester, 'Save');
      expect(find.text('₹300 due'), findsOneWidget);
      expect(find.text('To match their total'), findsNWidgets(2));

      // A line opens the meal, to correct it.
      await tapText(tester, 'Lunch');
      await tapText(tester, 'Skipped');
      await tapText(tester, 'Update');
      expect(find.text('₹220 due'), findsOneWidget);
    });

    testWidgets('can be changed, and stopped', (tester) async {
      await addPaidLunch(tester);
      await tapText(tester, 'How you pay');
      expect(find.text('Have you already paid Sharma?'), findsNothing);
      expect(find.text('Price of a plate'), findsNothing);
      expect(find.text('Which bills does this change?'), findsNothing);
      await tapText(tester, 'Monthly');
      await tapText(tester, 'Weekly');
      expect(find.textContaining('This applies from'), findsOneWidget);
      await tapText(tester, 'From the next one');
      await tapText(tester, 'Earlier ones too');
      expect(find.textContaining('This applies from'), findsNothing);
      await tapText(tester, 'Weekly');
      await tapText(tester, 'Monthly');
      await tapText(tester, 'Per plate');
      await tapText(tester, 'Fixed amount');
      expect(find.textContaining('This applies from'), findsOneWidget);
      await tester.enterText(field('Amount of each bill'), '2500');
      await tapText(tester, 'Save');
      expect(find.text('₹2,500 for each bill · Monthly'), findsOneWidget);
      expect(find.text('Prices'), findsNothing);

      await tapText(tester, 'How you pay');
      await tapText(tester, 'Remove');
      await tapText(tester, 'Remove');
      expect(find.text('Track what you pay?'), findsOneWidget);
    });
  });

  group('automatic marking', () {
    DateTime daysAgo(int days) => DateTime.now().subtract(Duration(days: days));

    testWidgets('is offered to those who set up before', (tester) async {
      await addMeal(Guest.id);
      await pumpApp(tester, session: const Guest());

      await tapText(tester, 'Mark automatically');
      expect(find.text('Mark meals automatically?'), findsNothing);
      final meal = await database.select(database.meals).getSingle();
      expect(meal.autoFrom, isNotNull);
    });

    testWidgets('is offered only once', (tester) async {
      await addMeal(Guest.id);
      await pumpApp(tester, session: const Guest());
      await tapText(tester, 'I’ll mark them myself');

      await tester.pumpWidget(const SizedBox());
      await pumpApp(tester, session: const Guest());
      expect(find.text('Mark meals automatically?'), findsNothing);
    });

    testWidgets('catches up a few days', (tester) async {
      await addMeal(Guest.id, autoFrom: daysAgo(3));
      await pumpApp(tester, session: const Guest());

      expect(
        find.text('3 meals from earlier days marked automatically'),
        findsOneWidget,
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));
    });

    testWidgets('asks about a long gap, day by day', (tester) async {
      await addMeal(Guest.id, autoFrom: daysAgo(10));
      await pumpApp(tester, session: const Guest());
      expect(find.text('Did you eat as usual?'), findsOneWidget);

      await tapText(tester, 'Choose days');
      await tester.tap(find.byType(Switch).first);
      await tester.pumpAndSettle();
      await tapText(tester, 'Save');

      expect(find.text('Did you eat as usual?'), findsNothing);
      final marks = await database.select(database.mealMarks).get();
      expect(marks.where((mark) => mark.status == 'skipped'), hasLength(1));
      expect(marks.where((mark) => mark.status == 'eaten'), hasLength(9));
    });

    testWidgets('can be corrected after being away', (tester) async {
      await addMeal(Guest.id, autoFrom: daysAgo(3));
      await pumpApp(tester, session: const Guest());
      await tester.pumpAndSettle(const Duration(seconds: 5));
      final yesterday = daysAgo(1);
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      await tapText(tester, 'Days off');
      await tapText(tester, 'Add days off');

      // From yesterday, by typing the date.
      await tester.tap(find.byIcon(Icons.calendar_month_rounded).first);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Switch to input'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byType(TextField).last,
        '${yesterday.month}/${yesterday.day}/${yesterday.year}',
      );
      await tapText(tester, 'OK');
      // Until today.
      await tapText(tester, 'Select');
      await tapText(tester, 'OK');
      await tapText(tester, 'Save');
      await tapText(tester, 'Skip them');

      final marks = await database.select(database.mealMarks).get();
      expect(marks.where((mark) => mark.status == 'skipped'), hasLength(1));
      expect(marks.where((mark) => mark.status == 'eaten'), hasLength(2));
    });
  });

  testWidgets('a meal can be changed for one date', (tester) async {
    await addMeal(Guest.id);
    await pumpApp(tester, session: const Guest());
    await tapText(tester, 'Lunch');

    await tapText(tester, '1 plate');
    await tester.tap(find.text('2 plates').last);
    await tester.pumpAndSettle();
    expect(find.text('Changed in advance by you'), findsNothing);
    await tapText(tester, 'Update');
    await tapText(tester, 'Lunch');
    expect(find.text('Changed in advance by you'), findsOneWidget);

    await tapText(tester, 'As usual');
    await tapText(tester, 'Update');
    await tapText(tester, 'Lunch');
    expect(find.text('Back to the usual plan'), findsOneWidget);
    expect(await database.select(database.mealMarks).get(), isEmpty);
  });

  testWidgets('the calendar can show a week, and remembers it', (tester) async {
    await addMeal(Guest.id);
    await pumpApp(tester, session: const Guest());
    await tester.ensureVisible(find.byTooltip('Show a week'));
    await tester.tap(find.byTooltip('Show a week'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Show a month'), findsOneWidget);
    expect(find.byType(CalendarDay), findsNWidgets(7));

    await tester.pumpWidget(const SizedBox());
    await pumpApp(tester, session: const Guest());
    expect(find.byType(CalendarDay), findsNWidgets(7));
  });

  testWidgets('providers to filter by stay in one row at the top', (
    tester,
  ) async {
    const names = ['Sharma Tiffin', 'Verma Mess', 'Office canteen', 'Gupta'];
    for (final name in names) {
      await MealLocalDataSource(database).saveVendor(
        Guest.id,
        Vendor(id: name, name: name, color: VendorColor.orange),
      );
    }
    await addMeal(Guest.id, vendorId: names.first);
    await pumpApp(tester, session: const Guest());

    final chips = find.byType(ChoiceChip);
    Set<double> heights() => {
      for (var index = 0; index <= names.length; index++)
        tester.getCenter(chips.at(index)).dy,
    };
    final before = heights();
    expect(before, hasLength(1));
    tester.view.physicalSize = const Size(390, 500);
    await tester.pumpAndSettle();
    final today = tester.getTopLeft(find.text('Today')).dy;
    await tester.drag(find.byType(AppMessageCard), const Offset(0, -100));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.text('Today')).dy, lessThan(today));
    expect(heights(), before);

    expect(find.text('Lunch'), findsOneWidget);
    final last = find.widgetWithText(ChoiceChip, names.last);
    await tester.ensureVisible(last);
    await tester.pumpAndSettle();
    await tester.tap(last);
    await tester.pumpAndSettle();
    expect(find.text('Lunch'), findsNothing);
  });

  testWidgets('app bar icons line up with the page', (tester) async {
    await addMeal(Guest.id);
    await pumpApp(tester, session: const Guest());

    expect(
      tester.getRect(find.byIcon(Icons.settings_rounded)).right,
      tester.getRect(find.byType(AppCard).first).right,
    );
  });

  testWidgets('one provider needs no filter', (tester) async {
    await MealLocalDataSource(database).saveVendor(
      Guest.id,
      const Vendor(id: 'sharma', name: 'Sharma', color: VendorColor.orange),
    );
    await addMeal(Guest.id, vendorId: 'sharma');
    await pumpApp(tester, session: const Guest());

    expect(find.text('Sharma'), findsOneWidget);
    expect(find.byType(ChoiceChip), findsNothing);
  });

  testWidgets('the page stays in place when the calendar changes', (
    tester,
  ) async {
    await addMeal(Guest.id);
    await pumpApp(tester, session: const Guest());
    tester.view.physicalSize = const Size(390, 500);
    await tester.pumpAndSettle();
    await tester.drag(
      find.byType(SingleChildScrollView).first,
      const Offset(0, -2000),
    );
    await tester.pumpAndSettle();

    final next = find.byIcon(Icons.chevron_right_rounded);
    final position = tester.getTopLeft(next);
    await tester.tap(find.byTooltip('Show a week'));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(next), position);
    await tester.tap(next);
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(next), position);
  });

  testWidgets('home and the months next to it show without loading', (
    tester,
  ) async {
    await addMeal(Guest.id);
    await pumpApp(tester, session: const Guest(), settle: false);
    expect(find.text('Lunch'), findsOneWidget);
    expect(find.byType(CalendarDay), findsWidgets);
    expect(find.byType(AppSkeleton), findsNothing);

    await tester.pumpAndSettle();
    for (final button in ['Next month', 'Show a week', 'Previous week']) {
      await tester.ensureVisible(find.byTooltip(button));
      await tester.tap(find.byTooltip(button));
      await tester.pump();
      expect(find.byType(AppSkeleton), findsNothing, reason: button);
      await tester.pumpAndSettle();
    }
  });

  testWidgets('the calendar goes back to today', (tester) async {
    await addMeal(Guest.id);
    await pumpApp(tester, session: const Guest());
    final today = find.byWidgetPredicate(
      (widget) => widget is CalendarDay && widget.isToday,
    );
    await tester.ensureVisible(find.byTooltip('Next month'));
    expect(find.byTooltip('Back to today'), findsNothing);

    await tester.tap(find.byTooltip('Next month'));
    await tester.pumpAndSettle();
    expect(today, findsNothing);

    await tester.tap(find.byTooltip('Back to today'));
    await tester.pumpAndSettle();
    expect(today, findsOneWidget);
    expect(find.byTooltip('Back to today'), findsNothing);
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
    await tester.tap(find.byTooltip('Edit provider'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove').last);
    await tester.pumpAndSettle();
    expect(find.text('You removed this provider.'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Removed'), findsOneWidget);
    expect(find.text('Add a provider'), findsOneWidget);
  });

  testWidgets('unmarking keeps the history, with a reason', (tester) async {
    await addMeal(Guest.id);
    await pumpApp(tester, session: const Guest());
    await tester.tap(find.byTooltip('Eaten'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lunch'));
    await tester.pumpAndSettle();

    await tapText(tester, 'Not marked');
    await tapText(tester, 'Ate outside');
    await tapText(tester, 'Update');
    await tapText(tester, 'Lunch');
    expect(find.text('Unmarked by you'), findsOneWidget);
    expect(find.text('Marked by you'), findsOneWidget);
    expect(find.textContaining('· Ate outside'), findsOneWidget);

    // The reason can still change, which is no new change of the mark.
    await tapText(tester, 'Other');
    await tester.enterText(find.byType(TextFormField), ' Fasting ');
    await tapText(tester, 'Update');
    await tapText(tester, 'Lunch');
    expect(find.text('Unmarked by you'), findsOneWidget);
    expect(find.textContaining('· Fasting'), findsOneWidget);
  });

  testWidgets('a meal changes only with the update button', (tester) async {
    await addMeal(Guest.id);
    await pumpApp(tester, session: const Guest());
    await tester.tap(find.byTooltip('Eaten'));
    await tester.pumpAndSettle();
    bool canUpdate() =>
        tester
            .widget<AppButton>(find.widgetWithText(AppButton, 'Update'))
            .onPressed !=
        null;

    await tapText(tester, 'Lunch');
    expect(canUpdate(), isFalse);
    await tapText(tester, 'Skipped');
    expect(canUpdate(), isTrue);
    await tapText(tester, 'Eaten');
    expect(canUpdate(), isFalse);

    // Closing the sheet drops the change.
    await tapText(tester, 'Skipped');
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();
    final marks = await database.select(database.mealMarks).get();
    expect(marks.single.status, 'eaten');
  });

  testWidgets('a guest who signs in keeps their meals', (tester) async {
    await addMeal(Guest.id);
    stored.add(asha);
    syncReturns(right(asha));
    await pumpApp(tester, session: const SignedIn('1'));

    expect(find.byTooltip('Settings'), findsOneWidget);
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
