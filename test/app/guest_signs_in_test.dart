import 'dart:typed_data';

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:image/image.dart' as image;
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/profile/data/datasources/picture_local_datasource.dart';
import 'package:meal_mark/features/profile/data/datasources/profile_local_datasource.dart';
import 'package:meal_mark/features/profile/data/repositories/profile_repository_impl.dart';

import '../features/profile/fake_profile_server.dart';
import '../features/sync/fake_sync_server.dart';
import '../features/sync/phone.dart' hide asha;
import 'test_app.dart';

/// Signing in only gives what is on this phone a backup, so that comes first. If
/// the account has a backup already, the user chooses, and that side replaces
/// everything of the other.
void main() {
  late FakeSyncServer meals;
  late FakeProfileServer names;
  late BehaviorSubject<UserSession> session;
  late TestApp app;

  Uint8List picture(int red) => image.encodeJpg(
    image.Image(width: 8, height: 8)..clear(image.ColorRgb8(red, 0, 0)),
  );
  final red = picture(255);
  final black = picture(0);

  /// Signs in to [userId], or closes the account picker if that is null.
  void picksAccount(String? userId) =>
      when(() => app.auth.signInWithGoogle()).thenAnswer((_) async {
        if (userId == null) return right(unit);
        names.userId = userId;
        session.add(SignedIn(userId));
        return right(unit);
      });

  setUp(() async {
    meals = FakeSyncServer();
    names = FakeProfileServer();
    session = BehaviorSubject.seeded(const Guest());
    app = TestApp(server: meals);
    when(() => app.auth.signOut()).thenAnswer((_) async {
      session.add(const Guest());
      return right(unit);
    });
    picksAccount('1');
    await app.addMeal(Guest.id);
    await ProfileLocalDataSource(app.database).saveUnsentName(Guest.id, 'Ravi');
    await PictureLocalDataSource(app.database).saveUnsent(Guest.id, red);
  });

  /// Unless they are open.
  Future<void> openSettings(WidgetTester tester) async {
    if (find.byType(AppProfileAvatar).evaluate().isNotEmpty) return;
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
  }

  Future<void> start(WidgetTester tester) async {
    await app.pump(
      tester,
      session: const Guest(),
      changes: session.stream,
      profileRepository: ProfileRepositoryImpl(
        names,
        ProfileLocalDataSource(app.database),
      ),
    );
    await openSettings(tester);
  }

  Future<void> signIn(WidgetTester tester) async {
    await tester.tapText('Sign in');
    await tester.tapText('Continue with Google');
    // Nothing moves on the page while the account opens.
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
  }

  /// Another phone has backed up meals to the account.
  Future<void> backUpElsewhere() async {
    final other = await Phone.create(meals);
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
    app.closeSyncOffers();
  }

  String nameOf(Uint8List? picture) =>
      picture == null ? 'none' : (listEquals(picture, red) ? 'red' : 'black');

  /// What the top of the settings shows.
  void expectShown(WidgetTester tester, String name, Uint8List picture) {
    final avatar = tester.widget<AppProfileAvatar>(
      find.byType(AppProfileAvatar),
    );
    expect((avatar.name, nameOf(avatar.picture)), (name, nameOf(picture)));
  }

  /// The meals the server has, without those that were deleted.
  Set<Object?> mealsOnServer() => {
    for (final row in meals.rows?.values ?? const Iterable.empty())
      if (row.kind == 'meals' && row.data != null) row.data!['name'],
  };

  /// Waits for what is sent a moment after each change.
  Future<void> sync(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  }

  testWidgets('keeps the name and picture in a new account', (tester) async {
    await start(tester);
    expectShown(tester, 'Ravi', red);

    await signIn(tester);
    await openSettings(tester);

    expectShown(tester, 'Ravi', red);
    expect(names.names, {'1': 'Ravi'});
  });

  testWidgets('keeps them over those of an account without meals', (
    tester,
  ) async {
    names.names['1'] = 'Asha';
    await start(tester);

    await signIn(tester);
    await openSettings(tester);

    expectShown(tester, 'Ravi', red);
    expect(names.names, {'1': 'Ravi'});
  });

  testWidgets('keeps what changed after signing out', (tester) async {
    await start(tester);
    await signIn(tester);
    await openSettings(tester);
    await tester.tapText('Sign out');
    expectShown(tester, 'Ravi', red);

    await ProfileLocalDataSource(app.database).saveUnsentName(Guest.id, 'Rav');
    await PictureLocalDataSource(app.database).saveUnsent(Guest.id, black);
    await tester.pumpAndSettle();
    expectShown(tester, 'Rav', black);
    await signIn(tester);
    await openSettings(tester);

    expectShown(tester, 'Rav', black);
    expect(names.names, {'1': 'Rav'});
  });

  group('to an account with a backup', () {
    setUp(() async {
      names.names['1'] = 'Asha';
      app.pictures.put('1', black);
      await backUpElsewhere();
    });

    testWidgets('and keeps what is on the phone, which replaces the backup', (
      tester,
    ) async {
      await start(tester);
      await signIn(tester);

      await tester.keepMeals(onPhone);
      await sync(tester);

      expect(find.text('Lunch'), findsOneWidget);
      expect(find.text('Dinner'), findsNothing);
      expect(mealsOnServer(), {'Lunch'});
      await openSettings(tester);
      expectShown(tester, 'Ravi', red);
      expect(names.names, {'1': 'Ravi'});
      expect(nameOf(app.pictures.pictures['1']!.bytes), 'red');
    });

    testWidgets('and uses that, which replaces what is on the phone', (
      tester,
    ) async {
      await start(tester);
      await signIn(tester);

      await tester.keepMeals(inAccount);
      await sync(tester);

      expect(find.text('Dinner'), findsOneWidget);
      expect(find.text('Lunch'), findsNothing);
      expect(mealsOnServer(), {'Dinner'});
      await openSettings(tester);
      expectShown(tester, 'Asha', black);
      expect(names.names, {'1': 'Asha'});
      expect(nameOf(app.pictures.pictures['1']!.bytes), 'black');

      // Nothing of the guest is left to come back.
      await tester.tapText('Sign out');
      expectShown(tester, 'Asha', black);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Dinner'), findsOneWidget);
      expect(find.text('Lunch'), findsNothing);
    });

    testWidgets('and keeps the picture if the backup has none', (tester) async {
      app.pictures.pictures.clear();
      await start(tester);
      await signIn(tester);

      await tester.keepMeals(inAccount);
      await sync(tester);
      await openSettings(tester);

      expectShown(tester, 'Asha', red);
    });

    testWidgets('and loses nothing by closing the picker for another', (
      tester,
    ) async {
      await start(tester);
      await signIn(tester);

      picksAccount(null);
      await tester.tapText('Use a different account');
      await openSettings(tester);

      expectShown(tester, 'Ravi', red);
      // It was the wrong account, so nothing of it changes.
      expect(names.names, {'1': 'Asha'});
      expect(nameOf(app.pictures.pictures['1']!.bytes), 'black');
      expect(mealsOnServer(), {'Dinner'});
    });

    testWidgets('and takes everything along to another account', (
      tester,
    ) async {
      await start(tester);
      await signIn(tester);

      // There is one account on this server, which is now that of someone new.
      meals.rows = null;
      picksAccount('2');
      await tester.tapText('Use a different account');
      await sync(tester);
      await openSettings(tester);

      expectShown(tester, 'Ravi', red);
      expect(names.names, {'1': 'Asha', '2': 'Ravi'});
    });
  });
}
