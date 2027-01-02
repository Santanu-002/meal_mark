import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/database/rows.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/meals/domain/entities/label_color.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/screens/day_screen.dart';
import 'package:meal_mark/features/meals/presentation/widgets/calendar_day.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/presentation/widgets/menu_form.dart';
import 'package:meal_mark/features/survey/data/models/survey_draft_model.dart';
import 'package:meal_mark/features/survey/domain/entities/survey_draft.dart';

import '../local_data_sources.dart';
import 'test_app.dart';

void main() {
  late TestApp app;

  setUp(() => app = TestApp());

  group('signed out', () {
    testWidgets('shows why sign-in failed', (tester) async {
      when(() => app.auth.signInWithGoogle())
          .thenAnswer((_) async => left(const ServerFailure('No luck')));
      await app.pump(tester);

      await tester.tap(find.text('Continue with Google'));
      await tester.pumpAndSettle();

      expect(find.text('No luck'), findsOneWidget);
    });

    testWidgets('can skip sign-in, and return to it', (tester) async {
      await app.addMeal(Guest.id);
      when(() => app.auth.setGuest(isGuest: any(named: 'isGuest')))
          .thenAnswer((call) async {
            final isGuest = call.namedArguments[#isGuest] as bool;
            when(() => app.auth.session)
                .thenReturn(isGuest ? const Guest() : const SignedOut());
          });
      await app.pump(tester);

      await tester.tap(find.text('Skip for now'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Settings'), findsOneWidget);
      verify(() => app.auth.setGuest(isGuest: true)).called(1);

      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      await tester.tapText('Sync and backup');
      expect(find.text('Continue with Google'), findsOneWidget);
      verifyNever(() => app.auth.setGuest(isGuest: false));
    });

    testWidgets('remembers a guest', (tester) async {
      await app.addMeal(Guest.id);
      await app.pump(tester, session: const Guest());

      expect(find.byTooltip('Settings'), findsOneWidget);
    });
  });

  group('registering', () {
    setUp(() {
      app.stored.add(null);
      app.syncReturns(right(newUser));
      app.storedGuest.add(null);
    });

    testWidgets('suggests the Google name and works offline', (tester) async {
      when(() => app.profiles.saveName('1', 'Asha Roy')).thenAnswer(
        (_) async => app.stored.add(newUser.copyWith(displayName: 'Asha Roy')),
      );
      await app.pump(
        tester,
        session: const SignedIn('1', googleName: 'Asha Roy'),
      );

      app.syncReturns(left(const NetworkFailure()));
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.text('Which meals do you take?'), findsOneWidget);

      await tester.tapText('Back');
      expect(find.widgetWithText(TextFormField, 'Asha Roy'), findsOneWidget);
    });

    testWidgets('suggests the name given as a guest', (tester) async {
      app.storedGuest.add(ravi);
      await app.pump(
        tester,
        session: const SignedIn('1', googleName: 'Asha Roy'),
      );

      expect(find.widgetWithText(TextFormField, 'Ravi'), findsOneWidget);
    });

    testWidgets('asks only for a name if meals are set up', (tester) async {
      await app.addMeal('1');
      app.storedGuest.add(ravi);
      when(() => app.profiles.saveName('1', 'Ravi')).thenAnswer((_) async {
        app.syncReturns(right(asha));
        app.stored.add(asha);
      });
      await app.pump(tester, session: const SignedIn('1'));

      expect(find.text('Sign out'), findsNothing);
      await tester.tapText('Continue');
      expect(find.byTooltip('Settings'), findsOneWidget);
    });

    testWidgets('rejects a name the API counts as too long', (tester) async {
      await app.pump(tester, session: const SignedIn('1'));

      // Two characters each for the API, but one on screen.
      await tester.enterText(find.byType(TextFormField), '\u0915\u093F' * 30);
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.text('Enter a shorter name'), findsOneWidget);
      verifyNever(() => app.profiles.saveName(any(), any()));
    });

    testWidgets('requires a name', (tester) async {
      await app.pump(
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
    setUp(() => app.addMeal('1'));

    testWidgets('opens on the first frame, without loading', (tester) async {
      app.stored.add(asha);
      app.syncReturns(left(const NetworkFailure()));
      await app.pump(
        tester,
        session: const SignedIn('1', googleName: 'Asha Roy'),
        settle: false,
      );

      expect(find.byTooltip('Settings'), findsOneWidget);
      await tester.pumpAndSettle();
    });

    testWidgets('opens offline and can sign out', (tester) async {
      app.stored.add(asha);
      app.syncReturns(left(const NetworkFailure()));
      await app.pump(
        tester,
        session: const SignedIn('1', googleName: 'Asha Roy'),
      );

      expect(find.byTooltip('Settings'), findsOneWidget);
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      await tester.tapText('Sign out');
      verify(() => app.auth.signOut()).called(1);
    });

    testWidgets('can retry the first sync of a second account', (tester) async {
      final sessions = StreamController<UserSession>();
      addTearDown(sessions.close);
      app.stored.add(asha);
      app.syncReturns(right(asha));
      when(() => app.profiles.watch('2')).thenAnswer((_) => Stream.value(null));
      when(() => app.profiles.sync('2', cancelled: any(named: 'cancelled')))
          .thenAnswer((_) async => left(const NetworkFailure()));
      await app.pump(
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
      app.stored.add(asha);
      var isCancelled = false;
      when(() => app.profiles.sync('1', cancelled: any(named: 'cancelled')))
          .thenAnswer((call) async {
            await (call.namedArguments[#cancelled] as Future<void>);
            isCancelled = true;
            return left(const NetworkFailure());
          });
      await app.pump(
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
      app.stored.add(null);
      app.syncReturns(left(const NetworkFailure()));
      await app.pump(
        tester,
        session: const SignedIn('1', googleName: 'Asha Roy'),
      );
      expect(find.text(const NetworkFailure().message), findsOneWidget);

      app.syncReturns(right(asha));
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();

      expect(find.byTooltip('Settings'), findsOneWidget);
    });
  });

  group('a guest', () {
    testWidgets('can go back from the survey to sign in after all', (
      tester,
    ) async {
      when(() => app.auth.setGuest(isGuest: any(named: 'isGuest')))
          .thenAnswer((call) async {
            final isGuest = call.namedArguments[#isGuest] as bool;
            when(() => app.auth.session)
                .thenReturn(isGuest ? const Guest() : const SignedOut());
          });
      await app.pump(tester);
      for (final goBack in [
        () => tester.tapText('Back'),
        // The phone's own.
        tester.binding.handlePopRoute,
      ]) {
        await tester.tapText('Skip for now');
        expect(find.text('What should we call you?'), findsOneWidget);
        await goBack();
        await tester.pumpAndSettle();
        expect(find.text('Continue with Google'), findsOneWidget);
      }
    });

    testWidgets('has to give a name in the survey', (tester) async {
      app.storedGuest.add(null);
      await app.pump(tester, session: const Guest());
      expect(find.text('What should we call you?'), findsOneWidget);

      await tester.tapText('Continue');
      expect(find.text('Enter a name to continue'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), ' Meera ');
      await tester.tapText('Continue');
      expect(find.text('Which meals do you take?'), findsOneWidget);
      verify(() => app.profiles.saveName(Guest.id, 'Meera')).called(1);
    });

    testWidgets('from before names were asked gives only that', (tester) async {
      await app.addMeal(Guest.id);
      app.storedGuest.add(null);
      await app.pump(tester, session: const Guest());

      await tester.enterText(find.byType(TextFormField), 'Meera');
      await tester.tapText('Continue');
      expect(find.byTooltip('Settings'), findsOneWidget);
    });

    testWidgets('can change their name in the settings', (tester) async {
      await app.addMeal(Guest.id);
      await app.pump(tester, session: const Guest());
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      await tester.tapText('Edit');

      await tester.enterText(find.byType(TextFormField), 'Ravi K');
      await tester.tapText('Save');
      expect(find.text('Ravi K'), findsOneWidget);
    });
  });

  group('the survey', () {
    testWidgets('sets up meals and providers, then marks one', (tester) async {
      await app.pump(tester, session: const Guest());
      await tester.tapText('Continue');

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
      await tester.tapText('Continue');
      await tester.tapText('Just track meals');
      expect(find.text('Not set up yet'), findsNothing);
      await tester.tapText('Continue');

      expect(find.text('30 minutes after its time'), findsWidgets);
      await tester.tapText('By hand');
      expect(find.text('30 minutes after its time'), findsNothing);
      await tester.tapText('Finish');

      expect(find.byTooltip('Settings'), findsOneWidget);
      expect(find.text('1:00 PM · Sharma Tiffin'), findsOneWidget);
      expect(find.text('Track what you pay?'), findsNothing);

      await tester.tap(find.byTooltip('Eaten'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(AppStatusBadge, 'Eaten'), findsOneWidget);
    });

    testWidgets('asks about sync only with an account', (tester) async {
      app.stored.add(asha);
      app.syncReturns(right(asha));
      Future<void> finish({required bool syncs}) async {
        await tester.tapText('Lunch');
        await tester.tapText('Continue');
        await tester.tapText('Skip');
        await tester.tapText('By hand');
        await tester.tapText('Continue');
        final sync = find.widgetWithText(
          AppSwitchField,
          'Sync with my account',
        );
        expect(tester.widget<AppSwitchField>(sync).value, isTrue);
        if (!syncs) await tester.tapText('Sync with my account');
        await tester.tapText('Finish');
      }

      Future<bool> syncs() async =>
          (await app.database.select(app.database.syncAccounts).getSingle())
              .isOn;

      await app.pump(tester, session: const SignedIn('1'));
      await finish(syncs: true);
      expect(find.byTooltip('Settings'), findsOneWidget);
      expect(await syncs(), isTrue);

      await app.database.delete(app.database.mealDays).go();
      await app.database.delete(app.database.meals).go();
      await (await SharedPreferences.getInstance()).remove(
        'has_finished_setup',
      );
      await tester.pumpWidget(const SizedBox());
      await app.pump(tester, session: const SignedIn('1'));
      await finish(syncs: false);
      expect(await syncs(), isFalse);
    });

    testWidgets('continues where it stopped', (tester) async {
      await app.pump(tester, session: const Guest());
      await tester.tapText('Continue');
      await tester.tap(find.text('Dinner'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      await tester.pumpWidget(const SizedBox());
      await app.pump(tester, session: const Guest());
      expect(find.text('Who are they from?'), findsOneWidget);

      await tester.tap(find.text('Back'));
      await tester.pumpAndSettle();
      expect(find.text('Dinner'), findsOneWidget);
    });

    testWidgets('plans automatic marking, with days off', (tester) async {
      await app.pump(tester, session: const Guest());
      await tester.tapText('Continue');
      await tester.tapText('Lunch');
      expect(find.text('1 plate · 1:00 PM'), findsOneWidget);
      await tester.tapText('Continue');
      await tester.tapText('Skip');

      await tester.tapText('30 minutes after its time');
      await tester.tapText('1 hour after its time');
      await tester.tapText('Continue');
      expect(find.text('Know when a meal is marked'), findsOneWidget);
      await tester.tapText('Not now');

      await tester.tapText('Add days off');
      await tester.tapText('Save');
      expect(find.text('Choose a date'), findsNWidgets(2));
      // Without an end, there is no other date to pick.
      await tester.tapText('I don’t know when it ends');
      expect(find.text('Choose a date'), findsOneWidget);
      await tester.tap(find.byIcon(AppIcons.calendar).last);
      await tester.pumpAndSettle();
      expect(find.byType(DatePickerDialog), findsNothing);
      await tester.tapText('I don’t know when it ends');
      // Only today.
      final dates = find.byIcon(AppIcons.calendar);
      for (final date in [dates.first, dates.last]) {
        await tester.tap(date);
        await tester.pumpAndSettle();
        await tester.tapText('OK');
      }
      await tester.tapText('Save');
      expect(find.text('All meals'), findsOneWidget);
      await tester.tapText('Finish');

      expect(find.text('Your meals are off'), findsOneWidget);
      expect(find.text('Mark meals automatically?'), findsNothing);
      await tester.tapText('I’m back');
      expect(find.text('Your meals are off'), findsNothing);
      final meal = await app.database.select(app.database.meals).getSingle();
      expect(meal.autoFrom, isNotNull);
      expect(meal.autoDelay, 60);
      expect(meal.notifiesWhenMarked, isFalse);
      expect(app.phone.scheduled, isEmpty);
    });
  });

  group('marking in the survey', () {
    final alike = find.widgetWithText(AppSwitchField, 'Same for all meals');
    Finder tileWith(String marking) =>
        find.widgetWithText(AppCardTile, marking);
    final usual = tileWith('30 minutes after its time');

    Future<void> openStep(WidgetTester tester, List<String> meals) async {
      await app.pump(tester, session: const Guest());
      await tester.tapText('Continue');
      for (final meal in meals) {
        await tester.tapText(meal);
      }
      await tester.tapText('Continue');
      await tester.tapText('Skip');
    }

    Future<Map<String, MealRow>> savedMeals() async => {
      for (final meal in await app.database.select(app.database.meals).get())
        meal.name: meal,
    };

    testWidgets('sets up each meal on its own', (tester) async {
      await openStep(tester, ['Lunch', 'Dinner']);
      expect(tester.widget<AppSwitchField>(alike).value, isTrue);
      expect(usual, findsNothing);

      await tester.tapText('Same for all meals');
      expect(usual, findsNWidgets(2));
      expect(find.text('Notify me when it’s done'), findsNothing);

      await tester.tapText('Dinner');
      await tester.tapText('By hand');
      await tester.tapText('Save');
      expect(usual, findsOneWidget);
      await tester.tapText('Lunch');
      await tester.tapText('30 minutes after its time');
      await tester.tapText('1 hour after its time');
      await tester.tapText('Save');
      expect(tileWith('1 hour after its time'), findsOneWidget);
      expect(tileWith('By hand'), findsOneWidget);

      // No meal notifies, so that is offered, and days off still apply.
      await tester.tapText('Continue');
      await tester.tapText('Turn on');
      expect(find.text('Add days off'), findsOneWidget);
      await tester.tapText('Finish');
      final {'Lunch': lunch, 'Dinner': dinner} = await savedMeals();
      expect(lunch.autoFrom, isNotNull);
      expect(lunch.autoDelay, 60);
      expect(lunch.notifiesWhenMarked, isTrue);
      expect(dinner.autoFrom, isNull);
      expect(dinner.notifiesWhenMarked, isFalse);
    });

    testWidgets('needs no days off if each meal is by hand', (tester) async {
      await openStep(tester, ['Lunch', 'Dinner']);
      await tester.tapText('Same for all meals');
      for (final meal in ['Lunch', 'Dinner']) {
        await tester.tapText(meal);
        await tester.tapText('By hand');
        await tester.tapText('Save');
      }

      await tester.tapText('Finish');
      expect((await savedMeals()).values.map((meal) => meal.autoFrom), [
        null,
        null,
      ]);
    });

    testWidgets('goes back to the same for all', (tester) async {
      await openStep(tester, ['Lunch', 'Dinner']);
      await tester.tapText('Same for all meals');
      await tester.tapText('Dinner');
      await tester.tapText('By hand');
      await tester.tapText('Save');
      await tester.tapText('Same for all meals');
      expect(usual, findsNothing);

      await tester.tapText('Continue');
      await tester.tapText('Not now');
      await tester.tapText('Finish');
      expect(
        (await savedMeals()).values.map((meal) => meal.autoFrom),
        everyElement(isNotNull),
      );
    });

    testWidgets('starts each meal with what was chosen for all', (
      tester,
    ) async {
      await openStep(tester, ['Lunch', 'Dinner']);
      expect(
        tester.getTopLeft(alike).dy,
        lessThan(tester.getTopLeft(find.text('Automatically')).dy),
      );
      await tester.tapText('By hand');
      await tester.tapText('Same for all meals');
      expect(find.text('Automatically'), findsNothing);
      expect(tileWith('By hand'), findsNWidgets(2));

      await tester.tapText('Lunch');
      await tester.tapText('Automatically');
      await tester.tapText('Save');
      await tester.tapText('Continue');
      await tester.tapText('Not now');
      await tester.tapText('Finish');
      final {'Lunch': lunch, 'Dinner': dinner} = await savedMeals();
      expect(lunch.autoFrom, isNotNull);
      expect(dinner.autoFrom, isNull);
    });

    testWidgets('has no switch for a single meal', (tester) async {
      await openStep(tester, ['Lunch']);
      expect(find.text('Automatically'), findsOneWidget);
      expect(alike, findsNothing);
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
      await app.pump(tester, session: const Guest());
      await tester.tapText('Continue');
      await tester.tapText('Lunch');
      await tester.tapText('Continue');
      await tester.tapText('Skip');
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
      app.phone.allowed = false;
      await openMarkingStep(tester);
      expect(isOn(tester), isFalse);
      await tester.tapText('Continue');
      await tester.tapText('Turn on');
      expect(app.phone.allowed, isTrue);

      await tester.tapText('Finish');
      final meal = await app.database.select(app.database.meals).getSingle();
      expect(meal.notifiesWhenMarked, isTrue);
      final titles = app.phone.scheduled.values.map((n) => n.title).toSet();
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

      await tester.tapText('Continue');
      expect(find.text('Know when a meal is marked'), findsNothing);
      expect(find.text('Add days off'), findsOneWidget);
    });

    testWidgets('go on with the survey if they are refused', (tester) async {
      app.phone
        ..allowed = false
        ..agrees = false;
      await openMarkingStep(tester);
      await tester.tapText('Continue');
      await tester.tapText('Turn on');
      await tester.tapText('Cancel');

      expect(app.phone.settingsOpened, 0);
      expect(find.text('Add days off'), findsOneWidget);
    });

    testWidgets('turn on after a visit to the settings, with a marking for '
        'each meal', (tester) async {
      app.phone
        ..allowed = false
        ..agrees = false;
      await app.pump(tester, session: const Guest());
      await tester.tapText('Continue');
      await tester.tapText('Lunch');
      await tester.tapText('Dinner');
      await tester.tapText('Continue');
      await tester.tapText('Skip');
      await tester.tapText('Same for all meals');
      await tester.tapText('Continue');
      await tester.tapText('Turn on');
      await tester.tapText('Open settings');
      app.phone.allowed = true;
      await visitSettings(tester);

      await tester.tapText('Finish');
      final meals = await app.database.select(app.database.meals).get();
      expect(meals.map((meal) => meal.notifiesWhenMarked), [true, true]);
    });

    testWidgets('turn on after allowing them in the settings', (tester) async {
      app.phone
        ..allowed = false
        ..agrees = false;
      await openMarkingStep(tester);
      await tester.tap(notify);
      await tester.pumpAndSettle();
      expect(isOn(tester), isFalse);

      // Back without allowing them.
      await tester.tapText('Open settings');
      await visitSettings(tester);
      expect(isOn(tester), isFalse);

      await tester.tap(notify);
      await tester.pumpAndSettle();
      await tester.tapText('Open settings');
      app.phone.allowed = true;
      await visitSettings(tester);
      expect(app.phone.settingsOpened, 2);
      expect(isOn(tester), isTrue);

      // Blocked later.
      app.phone.allowed = false;
      await visitSettings(tester);
      expect(isOn(tester), isFalse);
    });

    testWidgets('stop when they are turned off for a meal', (tester) async {
      await app.addMeal(Guest.id, autoFrom: DateTime.now(), notifies: true);
      await app.pump(tester, session: const Guest());
      expect(app.phone.scheduled, isNotEmpty);

      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      await tester.tapText('Meals');
      await tester.tapText('Lunch');
      await tester.ensureVisible(notify);
      await tester.tap(notify);
      await tester.pumpAndSettle();
      await tester.tapText('Save');
      expect(app.phone.scheduled, isEmpty);
    });

    testWidgets('open the day they are about', (tester) async {
      await app.addMeal(Guest.id, autoFrom: DateTime.now(), notifies: true);
      // This one opened the app.
      app.phone.openedNow.add('2026-12-30');
      await app.pump(tester, session: const Guest());
      expect(find.byType(DayScreen), findsOneWidget);

      // The same day again, from another meal.
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(DayScreen), findsNothing);
      app.phone.openedNow.add('2026-12-30');
      await tester.pumpAndSettle();
      expect(find.byType(DayScreen), findsOneWidget);

      // Another one while that page shows.
      app.phone.openedNow.add('2026-12-31');
      await tester.pumpAndSettle();
      expect(
        tester.widget<DayScreen>(find.byType(DayScreen)).date,
        DateTime.utc(2026, 12, 31),
      );
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(DayScreen), findsNothing);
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

    Future<void> addVendor() => app.database.mealSource.saveVendor(
      Guest.id,
      const Vendor(id: 'sharma', name: 'Sharma', color: LabelColor.orange),
    );

    /// A lunch from a vendor that costs ₹80.
    Future<void> addPaidLunch(WidgetTester tester) async {
      await addVendor();
      await app.addMeal(Guest.id, vendorId: 'sharma');
      await app.pump(tester, session: const Guest());
      await tester.closeBanner();
      await tester.tapText('Set up payments');
      await tester.enterText(field('Price of a plate'), '80');
      await tester.tapText('Save');
      expect(find.text('Choose an answer'), findsOneWidget);
      await tester.tapText('No, and I have old dues');
      await tester.enterText(field('How much do you owe today?'), '200');
      await tester.tapText('Save');
      await tester.tapText('Due now');
      expect(find.text('Due now'), findsOneWidget);
    }

    Future<void> goHome(WidgetTester tester) async {
      while (find.byTooltip('Settings').evaluate().isEmpty) {
        await tester.pageBack();
        await tester.pumpAndSettle();
      }
    }

    testWidgets('are set up in the survey, one card each', (tester) async {
      await app.pump(tester, session: const Guest());
      await tester.tapText('Continue');
      await tester.tapText('Lunch');
      await tester.tapText('Continue');
      for (final name in ['Sharma', 'Verma']) {
        await tester.tapText('Add a provider');
        await tester.enterText(find.byType(TextFormField), name);
        await tester.tapText('Save');
      }
      await tester.tapText('Continue');
      expect(find.text('Not set up yet'), findsNWidgets(2));
      expect(find.text('Skip'), findsOneWidget);

      await tester.tapText('Sharma');
      await tester.tapText('Per plate');
      await tester.tapText('Fixed amount');
      await tester.tapText('Not yet, I’ll pay in advance');
      await tester.tapText('Save');
      expect(find.text('Enter an amount'), findsOneWidget);
      await tester.enterText(field('Amount of each bill'), '2500');
      await tester.tapText('Save');
      expect(find.text('₹2,500 for each bill · Monthly'), findsOneWidget);

      await tester.tapText('Verma');
      await tester.tapText('Same as Sharma');
      expect(find.widgetWithText(TextFormField, '2500'), findsOneWidget);
      await tester.tapText('Yes, I paid in advance');
      await tester.enterText(field('How much did you pay?'), '3000');
      await tester.tapText('Save');
      expect(find.text('Choose a date'), findsNWidgets(2));
      for (final label in ['Paid on', 'For meals from']) {
        await tester.tapText(label);
        await tester.tap(
          find.descendant(
            of: find.ancestor(
              of: find.text(label),
              matching: find.byType(LabeledField),
            ),
            matching: find.byIcon(AppIcons.calendar),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tapText('OK');
      }
      await tester.tapText('Save');
      await tester.tapText('Continue');
      await tester.tapText('By hand');
      // Twice at once still saves the advance once.
      await tester.tap(find.text('Finish'));
      await tester.tapText('Finish');

      tester
        ..expectBalance('₹2,500', 'Due now')
        ..expectBalance('₹500', 'Advance left');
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
        await tester.tapText('OK');
      }

      await app.pump(tester, session: const Guest());
      await tester.tapText('Continue');
      await tester.tapText('Lunch');
      await tester.tapText('Continue');
      await tester.tapText('Add a provider');
      await tester.enterText(find.byType(TextFormField), 'Sharma');
      await tester.tapText('Save');
      await tester.tapText('Continue');
      await tester.tapText('Sharma');
      await tester.enterText(field('Price of a plate'), '80');
      await tester.tapText('Yes, I paid in advance');
      await tester.enterText(field('How much did you pay?'), '3000');
      await tester.pumpAndSettle();
      final dates = find.byIcon(AppIcons.calendar);
      await tester.ensureVisible(dates.last);
      await tester.pumpAndSettle();
      await pickDate(dates.at(1), from);
      await pickDate(dates.at(2), from);
      expect(find.text('₹2,280 left today'), findsOneWidget);
      expect(find.textContaining('9 meals since'), findsOneWidget);
      await tester.tapText('Save');
      await tester.tapText('Continue');
      await tester.tapText('By hand');
      // Days off count for the past, also for someone who marks by hand.
      await tester.tapText('Continue');
      await tester.tapText('Add days off');
      await pickDate(dates.first, from);
      await pickDate(dates.last, from.plusDays(1));
      await tester.tapText('Save');
      await tester.tapText('Finish');

      tester.expectBalance('₹2,440', 'Advance left');
      final marks = await app.database.select(app.database.mealMarks).get();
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
          Vendor(id: 'sharma', name: 'Sharma', color: LabelColor.orange),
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
      await app.pump(tester, session: const Guest());
      // The days since then may have been days off.
      await tester.tapText('Continue');
      if (isAutomatic) await tester.tapText('Not now');
      expect(find.text('Any days off?'), findsOneWidget);
      await tester.tapText('Finish');
    }

    testWidgets('mark the days since a survey was left', (tester) async {
      await resumeSurvey(tester, isAutomatic: false);
      tester.expectBalance('₹2,760', 'Advance left');
    });

    testWidgets('also count a meal from earlier today', (tester) async {
      await resumeSurvey(tester, isAutomatic: true);
      final meal = await app.database.select(app.database.meals).getSingle();
      expect(meal.autoFrom, DateUtils.dateOnly(DateTime.now()));
    });

    testWidgets('are offered once to those who set up before', (tester) async {
      await app.addMeal(Guest.id);
      await addVendor();
      await app.pump(tester, session: const Guest());
      // The one about marking first.
      final offer = find.text('Track what you pay?');
      expect(offer.hitTestable(), findsNothing);
      await tester.closeBanner();
      expect(offer.hitTestable(), findsOneWidget);
      await tester.closeBanner();
      expect(offer, findsNothing);

      await tester.pumpWidget(const SizedBox());
      await app.pump(tester, session: const Guest());
      expect(find.text('Track what you pay?'), findsNothing);
    });

    testWidgets('follow what is eaten and paid', (tester) async {
      await addPaidLunch(tester);
      await goHome(tester);
      tester.expectBalance('₹200', 'Due now');
      await tester.tap(find.byTooltip('Eaten'));
      await tester.pumpAndSettle();
      tester.expectBalance('₹200', 'Due now · ₹80 later');

      await tester.tapText('Due now · ₹80 later');
      await tester.tapText('Add a payment');
      await tester.tapText('Save');
      expect(find.text('Enter an amount'), findsOneWidget);
      await tester.enterText(field('Amount'), '300');
      await tester.tapText('Save');
      expect(find.text('Nothing due'), findsOneWidget);
      expect(find.text('Advance left'), findsOneWidget);
      expect(find.text('₹20'), findsOneWidget);

      await tester.tapText('Payment');
      await tester.tapText('Remove');
      await tester.tapText('Remove');
      expect(find.text('Due now'), findsOneWidget);
    });

    testWidgets('clear an old due before later meals', (tester) async {
      await addPaidLunch(tester);
      await tester.tapText('Add a payment');
      await tester.enterText(field('Amount'), '3000');
      await tester.tapText('For meals from a certain date');
      await tester.tap(find.byIcon(AppIcons.calendar).last);
      await tester.pumpAndSettle();
      // The first of next month.
      await tester.tap(find.byTooltip('Next month'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('1').hitTestable());
      await tester.pumpAndSettle();
      await tester.tapText('OK');
      expect(find.text('Clear the ₹200 due first'), findsOneWidget);
      await tester.tapText('Save');

      expect(find.text('Nothing due'), findsOneWidget);
      expect(find.text('₹2,800'), findsWidgets);
    });

    testWidgets('count another price, and a skipped meal', (tester) async {
      await addPaidLunch(tester);
      await goHome(tester);
      await tester.tap(find.byTooltip('Eaten'));
      await tester.pumpAndSettle();
      await tester.tapText('Lunch');
      await tester.tap(find.byIcon(AppIcons.edit));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byType(AppDialog),
          matching: find.byType(TextFormField),
        ),
        '95.5',
      );
      await tester.tapText('Save');
      await tester.tapText('Update');
      await tester.tapText('Lunch');
      expect(find.textContaining('₹95.50 a plate'), findsOneWidget);

      await tester.tapText('Skipped');
      await tester.tapText('Still charged');
      await tester.tapText('Update');
      await tester.tapText('Lunch');
      expect(find.textContaining('· Still charged'), findsOneWidget);
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      tester.expectBalance('₹200', 'Due now · ₹95.50 later');
    });

    testWidgets('follow a weekly menu, and say what a late price changes', (
      tester,
    ) async {
      await addPaidLunch(tester);
      await goHome(tester);
      await tester.tap(find.byTooltip('Eaten'));
      await tester.pumpAndSettle();
      await tester.tapText('Due now · ₹80 later');

      Future<void> startToday() async {
        await tester.tap(find.byIcon(AppIcons.calendar).hitTestable().first);
        await tester.pumpAndSettle();
        await tester.tapText('OK');
      }

      await tester.tapText('Add a menu');
      expect(find.byType(BottomSheet), findsNothing);
      await startToday();
      final day = DateTime.now().weekday - 1;
      final fields = find.descendant(
        of: find.byType(MenuForm),
        matching: find.byType(TextFormField),
      );
      // Saving stays in view at the end of the week, and shows what is missing.
      await tester.ensureVisible(fields.last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save').hitTestable());
      await tester.pumpAndSettle();
      expect(
        find.text('Enter the price of at least one day').hitTestable(),
        findsOneWidget,
      );
      await tester.ensureVisible(fields.at(day * 2));
      await tester.enterText(fields.at(day * 2), 'Rajma rice');
      await tester.enterText(fields.at(day * 2 + 1), '100');
      await tester.pumpAndSettle();
      expect(
        find.textContaining('This changes 1 meal you already had: ₹20 more'),
        findsOneWidget,
      );
      await tester.tapText('Save');
      final menu = find.textContaining('1 day · From');
      expect(menu, findsOneWidget);
      await goHome(tester);
      tester.expectBalance('₹200', 'Due now · ₹100 later');
      expect(find.textContaining('Rajma rice'), findsOneWidget);

      // The same page changes and removes it.
      Future<void> edit() async {
        await tester.ensureVisible(menu);
        await tester.tap(menu);
        await tester.pumpAndSettle();
        expect(find.text('Edit menu'), findsOneWidget);
        expect(find.text('Rajma rice'), findsOneWidget);
      }

      await tester.tapText('Due now · ₹100 later');
      await edit();
      await tester.ensureVisible(fields.at(day * 2 + 1));
      await tester.enterText(fields.at(day * 2 + 1), '90');
      await tester.tapText('Save');
      expect(menu, findsOneWidget);
      await edit();
      await tester.tapText('Remove');
      expect(find.text('Remove this menu?'), findsOneWidget);
      await tester.tapText('Remove');
      expect(menu, findsNothing);
      await goHome(tester);
      tester.expectBalance('₹200', 'Due now · ₹80 later');
    });

    testWidgets('have bills that can match the total of the provider', (
      tester,
    ) async {
      await addPaidLunch(tester);
      await goHome(tester);
      await tester.tap(find.byTooltip('Eaten'));
      await tester.pumpAndSettle();
      await tester.tapText('Due now · ₹80 later');
      await tester.tapText('Bills');
      await tester.tapText('1 meal · ₹280 due');
      expect(find.text('So far'), findsOneWidget);
      expect(find.text('Old dues'), findsWidgets);

      await tester.tapText('Their total is different');
      await tester.enterText(field('Amount'), '300');
      await tester.pumpAndSettle();
      expect(find.textContaining('₹20 will be added'), findsOneWidget);
      await tester.tapText('Save');
      expect(find.text('₹300 due'), findsOneWidget);
      expect(find.text('To match their total'), findsNWidgets(2));

      // A line opens the meal, to correct it.
      await tester.tapText('Lunch');
      await tester.tapText('Skipped');
      await tester.tapText('Update');
      expect(find.text('₹220 due'), findsOneWidget);
    });

    testWidgets('can be changed, and stopped', (tester) async {
      await addPaidLunch(tester);
      await tester.tapText('How you pay');
      expect(find.text('Have you already paid Sharma?'), findsNothing);
      expect(find.text('Price of a plate'), findsNothing);
      expect(find.text('Which bills does this change?'), findsNothing);
      await tester.tapText('Monthly');
      await tester.tapText('Weekly');
      expect(find.textContaining('This applies from'), findsOneWidget);
      await tester.tapText('From the next one');
      await tester.tapText('Earlier ones too');
      expect(find.textContaining('This applies from'), findsNothing);
      await tester.tapText('Weekly');
      await tester.tapText('Monthly');
      await tester.tapText('Per plate');
      await tester.tapText('Fixed amount');
      expect(find.textContaining('This applies from'), findsOneWidget);
      await tester.enterText(field('Amount of each bill'), '2500');
      await tester.tapText('Save');
      expect(find.text('₹2,500 for each bill · Monthly'), findsOneWidget);
      expect(find.text('Prices'), findsNothing);

      await tester.tapText('How you pay');
      await tester.tapText('Remove');
      await tester.tapText('Remove');
      expect(find.text('Track what you pay?'), findsOneWidget);
    });
  });

  group('automatic marking', () {
    DateTime daysAgo(int days) => DateTime.now().subtract(Duration(days: days));

    testWidgets('is offered to those who set up before', (tester) async {
      await app.addMeal(Guest.id);
      await app.pump(tester, session: const Guest());

      await tester.tapText('Mark automatically');
      expect(find.text('Mark meals automatically?'), findsNothing);
      final meal = await app.database.select(app.database.meals).getSingle();
      expect(meal.autoFrom, isNotNull);
    });

    testWidgets('is offered only once', (tester) async {
      await app.addMeal(Guest.id);
      await app.pump(tester, session: const Guest());
      await tester.closeBanner();

      await tester.pumpWidget(const SizedBox());
      await app.pump(tester, session: const Guest());
      expect(find.text('Mark meals automatically?'), findsNothing);
    });

    testWidgets('catches up a few days', (tester) async {
      await app.addMeal(Guest.id, autoFrom: daysAgo(3));
      await app.pump(tester, session: const Guest());

      expect(
        find.text('3 meals from earlier days marked automatically'),
        findsOneWidget,
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));
    });

    testWidgets('asks about a long gap, day by day', (tester) async {
      await app.addMeal(Guest.id, autoFrom: daysAgo(10));
      await app.pump(tester, session: const Guest());
      expect(find.text('Did you eat as usual?'), findsOneWidget);

      await tester.tapText('Choose days');
      await tester.tap(find.byType(Switch).first);
      await tester.pumpAndSettle();
      await tester.tapText('Save');

      expect(find.text('Did you eat as usual?'), findsNothing);
      final marks = await app.database.select(app.database.mealMarks).get();
      expect(marks.where((mark) => mark.status == 'skipped'), hasLength(1));
      expect(marks.where((mark) => mark.status == 'eaten'), hasLength(9));
      // The user said so, so no other phone may change it by itself.
      expect(marks.where((mark) => mark.isAutomatic), isEmpty);
    });

    testWidgets('can be corrected after being away', (tester) async {
      await app.addMeal(Guest.id, autoFrom: daysAgo(3));
      await app.pump(tester, session: const Guest());
      await tester.pumpAndSettle(const Duration(seconds: 5));
      final yesterday = daysAgo(1);
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      await tester.tapText('Days off');
      await tester.tapText('Add days off');

      // From yesterday, by typing the date.
      await tester.tap(find.byIcon(AppIcons.calendar).first);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Switch to input'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byType(TextField).last,
        '${yesterday.month}/${yesterday.day}/${yesterday.year}',
      );
      await tester.tapText('OK');
      // Until today.
      await tester.tapText('Select');
      await tester.tapText('OK');
      await tester.tapText('Save');
      await tester.tapText('Skip them');

      final marks = await app.database.select(app.database.mealMarks).get();
      expect(marks.where((mark) => mark.status == 'skipped'), hasLength(1));
      expect(marks.where((mark) => mark.status == 'eaten'), hasLength(2));
    });
  });

  testWidgets('a meal can be changed for one date', (tester) async {
    await app.addMeal(Guest.id);
    await app.pump(tester, session: const Guest());
    await tester.tapText('Lunch');

    await tester.tapText('1 plate');
    await tester.tap(find.text('2 plates').last);
    await tester.pumpAndSettle();
    expect(find.text('Changed in advance by you'), findsNothing);
    await tester.tapText('Update');
    await tester.tapText('Lunch');
    expect(find.text('Changed in advance by you'), findsOneWidget);

    await tester.tapText('As usual');
    await tester.tapText('Update');
    await tester.tapText('Lunch');
    expect(find.text('Back to the usual plan'), findsOneWidget);
    expect(await app.database.select(app.database.mealMarks).get(), isEmpty);
  });

  testWidgets('the calendar can show a week, and remembers it', (tester) async {
    await app.addMeal(Guest.id);
    await app.pump(tester, session: const Guest());
    await tester.ensureVisible(find.byTooltip('Show a week'));
    await tester.tap(find.byTooltip('Show a week'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Show a month'), findsOneWidget);
    expect(find.byType(CalendarDay), findsNWidgets(7));

    await tester.pumpWidget(const SizedBox());
    await app.pump(tester, session: const Guest());
    expect(find.byType(CalendarDay), findsNWidgets(7));
  });

  testWidgets('providers to filter by stay in one row at the top', (
    tester,
  ) async {
    const names = ['Sharma Tiffin', 'Verma Mess', 'Office canteen', 'Gupta'];
    for (final name in names) {
      await app.database.mealSource.saveVendor(
        Guest.id,
        Vendor(id: name, name: name, color: LabelColor.orange),
      );
    }
    await app.addMeal(Guest.id, vendorId: names.first);
    await app.pump(tester, session: const Guest());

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
    await tester.drag(
      find.byType(AppMessageCard).hitTestable(),
      const Offset(0, -100),
    );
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
    await app.addMeal(Guest.id);
    await app.pump(tester, session: const Guest());

    expect(
      tester.getRect(find.byIcon(AppIcons.settings)).right,
      tester.getRect(find.byType(AppCard).first).right,
    );
  });

  testWidgets('one provider needs no filter', (tester) async {
    await app.database.mealSource.saveVendor(
      Guest.id,
      const Vendor(id: 'sharma', name: 'Sharma', color: LabelColor.orange),
    );
    await app.addMeal(Guest.id, vendorId: 'sharma');
    await app.pump(tester, session: const Guest());

    // For today's meal, and below the calendar.
    expect(find.text('Sharma'), findsNWidgets(2));
    expect(find.byType(ChoiceChip), findsNothing);
  });

  testWidgets('the page stays in place when the calendar changes', (
    tester,
  ) async {
    await app.addMeal(Guest.id);
    await app.pump(tester, session: const Guest());
    tester.view.physicalSize = const Size(390, 500);
    await tester.pumpAndSettle();
    await tester.drag(
      find.byType(SingleChildScrollView).first,
      const Offset(0, -2000),
    );
    await tester.pumpAndSettle();

    final next = find.byIcon(AppIcons.next);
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
    await app.addMeal(Guest.id);
    await app.pump(tester, session: const Guest(), settle: false);
    expect(find.text('Lunch'), findsOneWidget);
    expect(find.byType(CalendarDay), findsWidgets);
    expect(find.byType(AppSkeleton), findsNothing);

    await tester.pumpAndSettle();
    for (final button in ['Next month', 'Show a week', 'Previous week']) {
      await tester.ensureVisible(find.byTooltip(button));
      await tester.tap(find.byTooltip(button));
      await tester.pump();
      expect(find.byType(AppSkeleton), findsNothing, reason: button);
      // Halfway, with both in view.
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(AppSkeleton), findsNothing, reason: button);
      await tester.pumpAndSettle();
    }
  });

  testWidgets('the calendar goes back to today', (tester) async {
    await app.addMeal(Guest.id);
    await app.pump(tester, session: const Guest());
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
    await app.addMeal(Guest.id);
    await app.pump(tester, session: const Guest());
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
    await app.addMeal(Guest.id);
    await app.pump(tester, session: const Guest());
    await tester.tap(find.byTooltip('Eaten'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lunch'));
    await tester.pumpAndSettle();

    await tester.tapText('Not marked');
    await tester.tapText('Ate outside');
    await tester.tapText('Update');
    await tester.tapText('Lunch');
    expect(find.text('Unmarked by you'), findsOneWidget);
    expect(find.text('Marked by you'), findsOneWidget);
    expect(find.textContaining('· Ate outside'), findsOneWidget);

    // The reason can still change, which is no new change of the mark.
    await tester.tapText('Other');
    await tester.enterText(find.byType(TextFormField), ' Fasting ');
    await tester.tapText('Update');
    await tester.tapText('Lunch');
    expect(find.text('Unmarked by you'), findsOneWidget);
    expect(find.textContaining('· Fasting'), findsOneWidget);
  });

  testWidgets('a meal changes only with the update button', (tester) async {
    await app.addMeal(Guest.id);
    await app.pump(tester, session: const Guest());
    await tester.tap(find.byTooltip('Eaten'));
    await tester.pumpAndSettle();
    bool canUpdate() =>
        tester
            .widget<AppButton>(find.widgetWithText(AppButton, 'Update'))
            .onPressed !=
        null;

    await tester.tapText('Lunch');
    expect(canUpdate(), isFalse);
    await tester.tapText('Skipped');
    expect(canUpdate(), isTrue);
    await tester.tapText('Eaten');
    expect(canUpdate(), isFalse);

    // Closing the sheet drops the change.
    await tester.tapText('Skipped');
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();
    final marks = await app.database.select(app.database.mealMarks).get();
    expect(marks.single.status, 'eaten');
  });

  testWidgets('a guest who signs in keeps their meals', (tester) async {
    await app.addMeal(Guest.id);
    app.stored.add(asha);
    app.syncReturns(right(asha));
    await app.pump(tester, session: const SignedIn('1'));

    expect(find.byTooltip('Settings'), findsOneWidget);
    expect(find.text('Lunch'), findsOneWidget);
  });

  testWidgets('asks which meals to use when both have some', (tester) async {
    await app.addMeal('1');
    await app.addMeal(Guest.id, id: 'guest lunch');
    app.stored.add(asha);
    app.syncReturns(right(asha));
    await app.pump(tester, session: const SignedIn('1'));

    await tester.keepMeals(inAccount);
    expect(find.text(inAccount), findsNothing);
    expect(find.byTooltip('Settings'), findsOneWidget);
  });
}
