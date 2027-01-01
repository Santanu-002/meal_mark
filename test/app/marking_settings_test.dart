import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/meals/presentation/widgets/auto_delay_dropdown.dart';
import 'package:meal_mark/features/meals/presentation/widgets/notify_field.dart';

import 'test_app.dart';

void main() {
  late TestApp app;

  const blocked = 'Notifications are off on this phone';
  const differs = 'Not all meals are marked the same way.';
  const alike = 'Same for all meals';

  setUp(() => app = TestApp());

  Finder switchOf(String label) => find.widgetWithText(AppSwitchField, label);

  Finder tileWith(String marking) => find.widgetWithText(AppCardTile, marking);

  Future<void> addDinner({DateTime? autoFrom}) =>
      app.addMeal(Guest.id, id: 'dinner', name: 'Dinner', autoFrom: autoFrom);

  Future<void> openSettings(WidgetTester tester, String page) async {
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.tapText(page);
  }

  Future<void> goBack(WidgetTester tester) async {
    await tester.pageBack();
    await tester.pumpAndSettle();
  }

  Future<List<MealRow>> savedMeals() => (app.database.select(
    app.database.meals,
  )..orderBy([(row) => OrderingTerm(expression: row.position)])).get();

  /// The gap above the dropdown, and the one below it.
  (double, double) gapsIn(WidgetTester tester, Type above) {
    final dropdown = tester.getRect(find.byType(AutoDelayDropdown));
    return (
      dropdown.top - tester.getRect(find.byType(above).first).bottom,
      tester.getRect(find.byType(NotifyField)).top - dropdown.bottom,
    );
  }

  testWidgets('the switch is as far from the dropdown as other fields', (
    tester,
  ) async {
    await app.addMeal(Guest.id, autoFrom: DateTime.now());
    await app.pump(tester, session: const Guest());
    await openSettings(tester, 'Marking & notifications');
    expect(gapsIn(tester, AppOptionGroup<bool>), (
      AppSpacing.lg,
      AppSpacing.lg,
    ));

    await goBack(tester);
    await tester.tapText('Meals');
    await tester.tapText('Lunch');
    expect(gapsIn(tester, AppSwitchField), (AppSpacing.md, AppSpacing.md));
  });

  group('the marking settings', () {
    testWidgets('mark every meal by hand', (tester) async {
      await app.addMeal(Guest.id, autoFrom: DateTime.now());
      await addDinner(autoFrom: DateTime.now());
      await app.pump(tester, session: const Guest());
      await openSettings(tester, 'Marking & notifications');
      expect(find.textContaining(differs), findsNothing);
      await tester.tapText('By hand');

      final meals = await savedMeals();
      expect(meals.map((meal) => meal.autoFrom), [null, null]);
      expect(find.text('Mark it'), findsNothing);

      await goBack(tester);
      expect(find.text('By hand'), findsOneWidget);
      // They have just chosen, so home does not ask.
      await goBack(tester);
      expect(find.text('Mark meals automatically?'), findsNothing);
    });

    testWidgets('mark every meal automatically, all alike', (tester) async {
      await app.addMeal(Guest.id, autoFrom: DateTime.now());
      await addDinner();
      await app.pump(tester, session: const Guest());
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      expect(find.text('Different for each meal'), findsOneWidget);

      await tester.tapText('Marking & notifications');
      expect(find.text('Automatically'), findsNothing);
      await tester.tapText(alike);
      // Nothing changes before the user chooses.
      expect(find.textContaining(differs), findsOneWidget);
      expect(find.text('Mark it'), findsNothing);
      expect((await savedMeals()).last.autoFrom, isNull);

      await tester.tapText('Automatically');
      expect(find.textContaining(differs), findsNothing);
      await tester.tapText('30 minutes after its time');
      await tester.tapText('1 hour after its time');
      await tester.tap(switchOf('Notify me when it’s done'));
      await tester.pumpAndSettle();

      for (final meal in await savedMeals()) {
        expect(meal.autoFrom, isNotNull);
        expect(meal.autoDelay, 60);
        expect(meal.notifiesWhenMarked, isTrue);
      }
      expect(app.phone.scheduled, isNotEmpty);
      await goBack(tester);
      expect(find.text('Automatically'), findsOneWidget);
    });

    testWidgets('mark one meal differently', (tester) async {
      await app.addMeal(Guest.id);
      await addDinner();
      await app.pump(tester, session: const Guest());
      await openSettings(tester, 'Marking & notifications');
      expect(tester.widget<AppSwitchField>(switchOf(alike)).value, isTrue);
      await tester.tapText(alike);
      expect(tileWith('By hand'), findsNWidgets(2));

      await tester.tapText('Dinner');
      await tester.tapText('Automatically');
      await tester.tapText('30 minutes after its time');
      await tester.tapText('1 hour after its time');
      await tester.tapText('Save');
      expect(tileWith('1 hour after its time'), findsOneWidget);
      expect(tileWith('By hand'), findsOneWidget);
      final [lunch, dinner] = await savedMeals();
      expect(lunch.autoFrom, isNull);
      expect(dinner.autoFrom, isNotNull);
      expect(dinner.autoDelay, 60);

      await goBack(tester);
      expect(find.text('Different for each meal'), findsOneWidget);
    });

    testWidgets('keep the list while the meals become alike', (tester) async {
      await app.addMeal(Guest.id);
      await addDinner(autoFrom: DateTime.now());
      await app.pump(tester, session: const Guest());
      await openSettings(tester, 'Marking & notifications');
      await tester.tapText('Dinner');
      await tester.tapText('By hand');
      await tester.tapText('Save');
      expect(tileWith('By hand'), findsNWidgets(2));
      expect(tester.widget<AppSwitchField>(switchOf(alike)).value, isFalse);

      // They have just chosen, so home does not ask.
      await goBack(tester);
      await goBack(tester);
      expect(find.text('Mark meals automatically?'), findsNothing);
    });

    testWidgets('have no switch for a single meal', (tester) async {
      await app.addMeal(Guest.id);
      await app.pump(tester, session: const Guest());
      await openSettings(tester, 'Marking & notifications');
      expect(find.text('Automatically'), findsOneWidget);
      expect(find.text(alike), findsNothing);
    });
  });

  group('a new meal', () {
    Future<MealRow> addMeal(WidgetTester tester) async {
      await app.pump(tester, session: const Guest());
      await openSettings(tester, 'Meals');
      await tester.tapText('Add a meal');
      await tester.enterText(find.byType(TextFormField), 'Late dinner');
      await tester.tap(
        find.byWidgetPredicate(
          (widget) => widget is AppChoiceButton && widget.label == 'Dinner',
        ),
      );
      await tester.pumpAndSettle();
      return (await savedMeals()).last;
    }

    testWidgets('is marked like the others', (tester) async {
      await app.addMeal(Guest.id, autoFrom: DateTime.now(), notifies: true);
      await addMeal(tester);
      expect(find.text('8:00 PM'), findsOneWidget);
      await tester.tapText('Save');

      final meal = (await savedMeals()).last;
      expect(meal.name, 'Late dinner');
      expect(meal.autoFrom, isNotNull);
      expect(meal.notifiesWhenMarked, isTrue);
    });

    testWidgets('is marked by hand if the others are', (tester) async {
      await app.addMeal(Guest.id);
      await addMeal(tester);
      await tester.tapText('Save');

      final meal = (await savedMeals()).last;
      expect(meal.name, 'Late dinner');
      expect(meal.autoFrom, isNull);
    });
  });

  testWidgets('a meal shows the time it gets when it turns automatic', (
    tester,
  ) async {
    await app.addMeal(Guest.id);
    await app.pump(tester, session: const Guest());
    await openSettings(tester, 'Meals');
    await tester.tapText('Lunch');
    expect(find.text('1:00 PM'), findsNothing);
    await tester.ensureVisible(switchOf('Mark automatically'));
    await tester.tap(switchOf('Mark automatically'));
    await tester.pumpAndSettle();
    expect(find.text('1:00 PM'), findsOneWidget);
  });

  group('if the phone blocks notifications', () {
    setUp(() => app.phone.allowed = false);

    testWidgets('home offers to turn them on', (tester) async {
      await app.addMeal(Guest.id, autoFrom: DateTime.now(), notifies: true);
      await app.pump(tester, session: const Guest());
      expect(find.text(blocked), findsOneWidget);

      await tester.tapText('Turn on');
      expect(app.phone.allowed, isTrue);
      expect(find.text(blocked), findsNothing);
    });

    testWidgets('home asks once, and the settings still say so', (
      tester,
    ) async {
      await app.addMeal(Guest.id, autoFrom: DateTime.now(), notifies: true);
      await app.pump(tester, session: const Guest());
      await tester.closeBanner();
      expect(find.text(blocked), findsNothing);

      await tester.pumpWidget(const SizedBox());
      await app.pump(tester, session: const Guest());
      expect(find.text(blocked), findsNothing);
      await openSettings(tester, 'Marking & notifications');
      expect(find.text(blocked), findsOneWidget);
      expect(find.byTooltip('Close'), findsNothing);
    });

    testWidgets('nobody is bothered whose meals do not notify', (tester) async {
      await app.addMeal(Guest.id, autoFrom: DateTime.now());
      await addDinner();
      await app.pump(tester, session: const Guest());
      expect(find.text(blocked), findsNothing);
    });
  });
}
