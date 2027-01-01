import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:image/image.dart' as image;
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';

import '../local_data_sources.dart';
import 'test_app.dart';

void main() {
  late TestApp app;

  Uint8List picture(int red) => image.encodeJpg(
    image.Image(width: 8, height: 8)..clear(image.ColorRgb8(red, 0, 0)),
  );
  final red = picture(255);
  final black = picture(0);

  setUp(() => app = TestApp());

  Future<void> tapButton(WidgetTester tester, String label) async {
    await tester.tap(find.byTooltip(label));
    await tester.pumpAndSettle();
  }

  /// Opens the choices of the camera button, and takes [choice].
  Future<void> changePicture(WidgetTester tester, String choice) async {
    await tapButton(tester, 'Change your picture');
    await tester.tapText(choice);
  }

  Future<void> openSettings(
    WidgetTester tester, {
    UserSession session = const Guest(),
  }) async {
    await app.addMeal(session.ownerId!);
    await app.pump(tester, session: session);
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
  }

  group('the top of the settings', () {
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
      // The button beside the name does not push them apart.
      expect(
        tester.getTopLeft(find.text('asha@example.com')).dy -
            tester.getBottomLeft(find.text('asha')).dy,
        AppSpacing.xxs,
      );
    });

    testWidgets('has the camera button on the edge of the picture', (
      tester,
    ) async {
      await openSettings(tester);

      final picture = tester.getRect(find.byType(AppProfileAvatar));
      final button = tester.getCenter(find.byTooltip('Change your picture'));
      final screen = tester.getRect(find.byType(Scaffold).last);

      expect(
        (button - picture.center).distance,
        moreOrLessEquals(picture.width / 2, epsilon: 0.5),
      );
      expect(picture.center.dx, moreOrLessEquals(screen.center.dx));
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
      await tapButton(tester, 'Change your picture');
      expect(find.text('Remove picture'), findsNothing);

      app.picker.next = () async => red;
      await tester.tapText('Gallery');
      expect(find.text('Gallery'), findsNothing);
      expect(shown(tester), {red});

      app.picker.next = () async => black;
      await changePicture(tester, 'Camera');
      expect(shown(tester), {black});

      await changePicture(tester, 'Remove picture');
      expect(
        find.descendant(
          of: find.byType(AppDialog),
          matching: find.byType(Text),
        ),
        findsNWidgets(3),
      );
      expect(find.text('Remove your picture?'), findsOneWidget);
      await tester.tapText('Remove');
      expect(find.text('Gallery'), findsNothing);
      expect(shown(tester), {null});
      expect(app.pictures.requests, isEmpty);
    });

    testWidgets('stays if the user picks none, or one that cannot be used', (
      tester,
    ) async {
      await openSettings(tester);
      app.picker.next = () async => red;
      await changePicture(tester, 'Gallery');

      app.picker.next = () async => null;
      await changePicture(tester, 'Gallery');
      expect(shown(tester), {red});

      app.picker.next = () => throw const ValidationException('Not a picture');
      await changePicture(tester, 'Gallery');
      expect(find.text('Not a picture'), findsOneWidget);
      expect(shown(tester), {red});
    });

    testWidgets('stays if the user does not confirm', (tester) async {
      await openSettings(tester);
      app.picker.next = () async => red;
      await changePicture(tester, 'Gallery');

      await changePicture(tester, 'Remove picture');
      await tester.tapText('Cancel');

      expect(shown(tester), {red});
    });
  });

  group('the picture of an account', () {
    setUp(() {
      app.stored.add(asha);
      app.syncReturns(right(asha));
    });

    Future<void> choose(WidgetTester tester, Uint8List picture) async {
      app.picker.next = () async => picture;
      await changePicture(tester, 'Gallery');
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
    await app.database.pictureSource.saveUnsent(Guest.id, red);

    await openSettings(tester, session: const SignedIn('1'));

    expect(shown(tester), {red});
    expect(app.pictures.requests, isEmpty);
  });
}
