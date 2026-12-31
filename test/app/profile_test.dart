import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:image/image.dart' as image;

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/profile/data/datasources/picture_local_datasource.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';

import 'test_app.dart';

void main() {
  late TestApp app;

  Uint8List picture(int red) => image.encodeJpg(
    image.Image(width: 8, height: 8)..clear(image.ColorRgb8(red, 0, 0)),
  );
  final red = picture(255);
  final black = picture(0);

  setUp(() async {
    app = TestApp();
    await app.addMeal(Guest.id);
    await app.addMeal('1', id: 'lunch-1');
  });

  Future<void> openSettings(
    WidgetTester tester, {
    UserSession session = const Guest(),
  }) async {
    await app.pump(tester, session: session);
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
  }

  group('the card in the settings', () {
    testWidgets('shows a guest their name, and its first letter', (
      tester,
    ) async {
      await openSettings(tester);

      expect(find.text('Ravi'), findsOneWidget);
      expect(find.text('R'), findsOneWidget);
      expect(find.text('Your name'), findsNothing);
    });

    testWidgets('also shows which account is signed in', (tester) async {
      const profile = Profile(
        id: '1',
        displayName: 'asha',
        email: 'asha@example.com',
      );
      app.stored.add(profile);
      app.syncReturns(right(profile));

      await openSettings(tester, session: const SignedIn('1'));

      expect(find.text('asha@example.com'), findsOneWidget);
      expect(find.text('A'), findsOneWidget);
    });

    testWidgets('opens the profile, where the name can be changed', (
      tester,
    ) async {
      await openSettings(tester);
      await tester.tapText('Ravi');
      expect(find.text('Profile'), findsOneWidget);

      await tester.enterText(find.byType(AppTextField), 'Ravi Kumar');
      await tester.tapText('Save');

      expect(find.text('Profile'), findsNothing);
      expect(find.text('Ravi Kumar'), findsOneWidget);
    });
  });

  /// What every avatar on the screen shows. Null for a letter.
  Set<Uint8List?> shown(WidgetTester tester) => {
    for (final avatar in tester.widgetList<AppProfileAvatar>(
      find.byType(AppProfileAvatar),
    ))
      avatar.picture,
  };

  group('the picture', () {
    testWidgets('of a guest is chosen, replaced and removed', (tester) async {
      await openSettings(tester);
      await tester.tapText('Ravi');
      expect(find.text('Remove picture'), findsNothing);

      app.picker.next = () async => red;
      await tester.tapText('Gallery');
      expect(shown(tester), {red});

      app.picker.next = () async => black;
      await tester.tapText('Camera');
      expect(shown(tester), {black});

      await tester.tapText('Remove picture');
      expect(find.text('Remove your picture?'), findsOneWidget);
      await tester.tapText('Remove');
      expect(shown(tester), {null});
      expect(app.pictures.requests, isEmpty);
    });

    testWidgets('stays if the user picks none, or one that cannot be used', (
      tester,
    ) async {
      await openSettings(tester);
      await tester.tapText('Ravi');
      app.picker.next = () async => red;
      await tester.tapText('Gallery');

      app.picker.next = () async => null;
      await tester.tapText('Gallery');
      expect(shown(tester), {red});

      app.picker.next = () => throw const ValidationException('Not a picture');
      await tester.tapText('Gallery');
      expect(find.text('Not a picture'), findsOneWidget);
      expect(shown(tester), {red});

      app.picker.next = () async => black;
      await tester.tapText('Gallery');
      expect(find.text('Not a picture'), findsNothing);
    });
  });

  group('the picture of an account', () {
    setUp(() {
      app.stored.add(asha);
      app.syncReturns(right(asha));
    });

    Future<void> choose(WidgetTester tester, Uint8List picture) async {
      app.picker.next = () async => picture;
      await tester.tapText('Asha');
      await tester.tapText('Gallery');
      // Next to the sheet, which closes it.
      await tester.tapAt(const Offset(10, 10));
      await tester.pumpAndSettle();
    }

    Future<void> changeSync(WidgetTester tester) async {
      await tester.tapText('Sync and backup');
      await tester.tapText('Sync with my account');
      await tester.pageBack();
      await tester.pumpAndSettle();
    }

    testWidgets('stays on the phone while sync is off', (tester) async {
      await openSettings(tester, session: const SignedIn('1'));

      await choose(tester, red);

      expect(shown(tester), {red});
      expect(app.pictures.requests, isEmpty);
    });

    testWidgets('is sent once sync is on, and after each change', (
      tester,
    ) async {
      await openSettings(tester, session: const SignedIn('1'));
      await choose(tester, red);

      await changeSync(tester);
      expect(app.pictures.pictures['1']?.bytes, red);

      await choose(tester, black);
      expect(app.pictures.pictures['1']?.bytes, black);

      await changeSync(tester);
      await choose(tester, red);
      expect(app.pictures.pictures['1']?.bytes, black);
    });

    testWidgets('comes from the account once sync is on', (tester) async {
      app.pictures.put('1', red);
      await openSettings(tester, session: const SignedIn('1'));
      expect(shown(tester), {null});

      await changeSync(tester);

      expect(shown(tester), {red});
    });

    testWidgets('is only sent by hand if the user wants that', (tester) async {
      await openSettings(tester, session: const SignedIn('1'));
      await tester.tapText('Sync and backup');
      await tester.tapText('Sync with my account');
      await tester.tapText('After every change');
      await tester.tapText('Only when I tap Sync now');
      await tester.pageBack();
      await tester.pumpAndSettle();

      await choose(tester, red);
      expect(app.pictures.pictures, isEmpty);

      await tester.tapText('Sync and backup');
      // The time it was synced is saved in whole seconds.
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(seconds: 1)),
      );
      await tester.tapText('Sync now');
      expect(app.pictures.pictures['1']?.bytes, red);
    });
  });

  testWidgets('a guest who signs in keeps their picture', (tester) async {
    app.stored.add(asha);
    app.syncReturns(right(asha));
    await PictureLocalDataSource(app.database).saveUnsent(Guest.id, red);

    await openSettings(tester, session: const SignedIn('1'));

    expect(shown(tester), {red});
    expect(app.pictures.requests, isEmpty);
  });
}
