import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' show right;
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/profile/data/datasources/picture_local_datasource.dart';
import 'package:meal_mark/features/sync/presentation/widgets/sync_offer_sheet.dart';

import '../features/sync/phone.dart' hide asha;
import 'test_app.dart';

/// Someone signed in, and was never asked about sync.
void main() {
  late TestApp app;

  const offer = 'Keep your meals in your account?';
  const question = 'Which meals do you want to keep?';
  final sheet = find.byType(SyncOfferSheet);

  setUp(() async {
    app = TestApp();
    app.stored.add(asha);
    app.syncReturns(right(asha));
    app.offerSync();
    await app.addMeal('1');
  });

  /// Opens the app anew, with what is saved on the phone.
  Future<void> launch(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await app.pump(tester, session: const SignedIn('1'));
  }

  Future<void> openSettings(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
  }

  Future<void> goBack(WidgetTester tester) async {
    await tester.pageBack();
    await tester.pumpAndSettle();
  }

  /// To another app and back.
  Future<void> leaveAndReturn(WidgetTester tester) async {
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

  /// As if the user had closed the sheet [ago].
  Future<void> closedBefore(Duration ago) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setInt(
      'banner_closed_at_sync_offer',
      DateTime.now().subtract(ago).millisecondsSinceEpoch,
    );
    // Later than any launch here.
    await preferences.setInt('banner_closed_in_sync_offer', 1000);
  }

  group('home', () {
    testWidgets('opens the offer by itself, and closes it once sync is on', (
      tester,
    ) async {
      await launch(tester);
      expect(sheet, findsOneWidget);
      expect(find.text(offer), findsOneWidget);
      expect(app.server.rows, isNull);

      await tester.tapText('Turn on sync');
      expect(sheet, findsNothing);
      expect(app.server.keysOf('meals'), {'lunch'});

      for (var i = 0; i < 4; i++) {
        await launch(tester);
        expect(sheet, findsNothing);
      }
    });

    testWidgets('offers it again on the third launch after closing', (
      tester,
    ) async {
      await launch(tester);
      await tester.closeSheet();
      expect(sheet, findsNothing);
      // Coming back from another page is no reason to ask.
      await openSettings(tester);
      await goBack(tester);
      expect(sheet, findsNothing);

      await launch(tester);
      expect(sheet, findsNothing);
      await launch(tester);
      expect(sheet, findsNothing);
      await launch(tester);
      expect(sheet, findsOneWidget);
    });

    testWidgets('offers it again after two days, also without a launch', (
      tester,
    ) async {
      await launch(tester);
      await tester.closeSheet();
      await closedBefore(const Duration(hours: 47));
      await leaveAndReturn(tester);
      expect(sheet, findsNothing);

      await closedBefore(const Duration(days: 2));
      await leaveAndReturn(tester);
      expect(sheet, findsOneWidget);
      // Only one.
      await leaveAndReturn(tester);
      expect(sheet, findsOneWidget);
    });

    testWidgets('waits until the user is back from another page', (
      tester,
    ) async {
      await launch(tester);
      await tester.closeSheet();
      await openSettings(tester);
      await closedBefore(const Duration(days: 2));
      await leaveAndReturn(tester);
      expect(sheet, findsNothing);

      await goBack(tester);
      expect(sheet, findsOneWidget);
    });

    testWidgets('says why sync could not be turned on, and stays open', (
      tester,
    ) async {
      app.server.before = (_) async => throw const NetworkException();
      final message = find.text(const NetworkFailure().message);
      await launch(tester);
      await tester.tapText('Turn on sync');

      // In the sheet, as it covers a snack bar.
      expect(find.descendant(of: sheet, matching: message), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);

      app.server.before = null;
      await tester.tapText('Turn on sync');
      expect(sheet, findsNothing);
      expect(message, findsNothing);
    });

    testWidgets('does not show an error from before', (tester) async {
      await launch(tester);
      await tester.closeSheet();
      app.server.before = (_) async => throw const NetworkException();
      await openSettings(tester);
      await tester.tapText('Sync and backup');
      await tester.tapText('Sync with my account');
      await tester.pump(const Duration(seconds: 10));
      await goBack(tester);
      await closedBefore(const Duration(days: 2));
      await leaveAndReturn(tester);
      await goBack(tester);

      expect(sheet, findsOneWidget);
      expect(find.text(const NetworkFailure().message), findsNothing);
    });
  });

  testWidgets('a guest is not offered it', (tester) async {
    await app.addMeal(Guest.id, id: 'guest');
    await app.pump(tester, session: const Guest());
    expect(sheet, findsNothing);
    await openSettings(tester);
    expect(find.text(offer), findsNothing);
  });

  group('the settings', () {
    setUp(() => closedBefore(Duration.zero));

    testWidgets('offer it in a banner until sync is on', (tester) async {
      await launch(tester);
      expect(sheet, findsNothing);
      await openSettings(tester);
      expect(find.text(offer), findsOneWidget);

      await tester.tapText('Turn on sync');
      expect(find.text(offer), findsNothing);
      expect(app.server.keysOf('meals'), {'lunch'});
    });

    testWidgets('can close the banner without closing the one on home', (
      tester,
    ) async {
      await launch(tester);
      await openSettings(tester);
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      expect(find.text(offer), findsNothing);

      await goBack(tester);
      await openSettings(tester);
      expect(find.text(offer), findsNothing);
      await goBack(tester);
      await closedBefore(const Duration(days: 2));
      await leaveAndReturn(tester);
      expect(sheet, findsOneWidget);
    });

    testWidgets('say once why the sync page could not turn it on', (
      tester,
    ) async {
      app.server.before = (_) async => throw const NetworkException();
      final message = find.text(const NetworkFailure().message);
      await launch(tester);
      await openSettings(tester);
      await tester.tapText('Sync and backup');
      await tester.tapText('Sync with my account');
      expect(message, findsOneWidget);
      await tester.pump(const Duration(seconds: 10));
      await tester.pumpAndSettle();
      expect(message, findsNothing);

      await goBack(tester);
      expect(message, findsNothing);
    });
  });

  group('with a backup from another phone,', () {
    final beach = Uint8List.fromList([1, 2, 3]);
    final forest = Uint8List.fromList([4, 5, 6]);

    setUp(() async {
      final other = await Phone.create(app.server);
      addTearDown(other.database.close);
      await other.sync.saveSettings('asha', isOn: true);
      await other.addMeal('dinner', owner: 'asha', days: 2);
      await other.syncNow();
      app.pictures.put('1', forest);
      await PictureLocalDataSource(app.database).saveUnsent('1', beach);
      app.offerSync();
    });

    for (final (choice, meal, picture) in [
      (inAccount, 'dinner', forest),
      (onPhone, 'lunch', beach),
    ]) {
      testWidgets('keeping "$choice" also decides the picture', (tester) async {
        await launch(tester);
        await tester.tapText('Turn on sync');
        expect(find.text(question), findsOneWidget);
        await tester.keepMeals(choice);
        await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();

        expect(sheet, findsNothing);
        expect(find.text(question), findsNothing);
        expect(app.server.keysOf('meals'), {meal});
        expect(app.pictures.pictures['1']!.bytes, picture);
        final here = await PictureLocalDataSource(app.database).getPicture('1');
        expect(here!.bytes, picture);
      });
    }
  });
}
