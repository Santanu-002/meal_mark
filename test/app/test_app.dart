import 'dart:async';
import 'dart:typed_data';

import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meal_mark/app/app.dart';
import 'package:meal_mark/app/bootstrap/app_bootstrap.dart';
import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/domain/repositories/auth_repository.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_di_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/profile/data/datasources/picture_picker_local_datasource.dart';
import 'package:meal_mark/features/profile/domain/entities/picture_source.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';
import 'package:meal_mark/features/payments/presentation/widgets/balance_tile.dart';
import 'package:meal_mark/features/profile/domain/repositories/profile_repository.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_di_providers.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_di_providers.dart';

import '../features/profile/fake_picture_server.dart';
import '../features/sync/fake_sync_server.dart';
import '../local_data_sources.dart';
import 'fake_background_service.dart';
import 'fake_notification_service.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockProfileRepository extends Mock implements ProfileRepository {}

/// The gallery and the camera, which both give [next].
class FakePicturePicker implements PicturePickerLocalDataSource {
  Future<Uint8List?> Function() next = () async => null;

  @override
  Future<Uint8List?> pick(PictureSource source) => next();

  @override
  Future<Uint8List?> takeLost() async => null;
}

const newUser = Profile(id: '1');
const asha = Profile(id: '1', displayName: 'Asha');
const ravi = Profile(id: Guest.id, displayName: 'Ravi');

/// The whole app on a phone, with its own database. Only the account, the
/// server and notifications are not real. Create it in `setUp`.
class TestApp {
  TestApp({FakeSyncServer? server}) : server = server ?? FakeSyncServer() {
    registerFallbackValue(Future<void>.value());
    closeSyncOffers();
    PackageInfo.setMockInitialValues(
      appName: 'Meal Mark',
      packageName: 'com.mealmark.app',
      version: '1.2.3',
      buildNumber: '45',
      buildSignature: '',
    );
    addTearDown(stored.close);
    addTearDown(storedGuest.close);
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
    when(() => profiles.copyToGuest(any())).thenAnswer((_) async {});
    when(() => profiles.moveGuestName(any(), replaces: any(named: 'replaces')))
        .thenAnswer((_) async => false);
    when(() => profiles.watch('1')).thenAnswer((_) => stored.stream);
    when(() => auth.signOut()).thenAnswer((_) async => right(unit));
    when(() => auth.checkConnection()).thenAnswer((_) async => right(unit));
  }

  final FakeSyncServer server;
  final pictures = FakePictureServer();
  final picker = FakePicturePicker();
  final phone = FakeNotificationService();
  final background = FakeBackgroundService();
  final auth = MockAuthRepository();
  final profiles = MockProfileRepository();

  /// The web pages that were opened.
  final openedLinks = <String>[];

  /// The profile on the device.
  final stored = BehaviorSubject<Profile?>();
  final storedGuest = BehaviorSubject<Profile?>.seeded(ravi);
  final database = AppDatabase(
    DatabaseConnection(
      NativeDatabase.memory(),
      closeStreamsSynchronously: true,
    ),
  );

  /// As if the user had just closed the sheet on home, which covers it, and the
  /// banner in the settings. Forgets all other preferences.
  void closeSyncOffers() => SharedPreferences.setMockInitialValues({
    for (final name in ['sync_offer', 'sync']) ...{
      'banner_closed_at_$name': DateTime.now().millisecondsSinceEpoch,
      // Later than any launch in a test.
      'banner_closed_in_$name': 1000,
    },
  });

  /// As on a new phone, where nothing was closed. Call it before [pump].
  void offerSync() => SharedPreferences.setMockInitialValues({});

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
    String name = 'Lunch',
    DateTime? autoFrom,
    bool notifies = false,
    String? vendorId,
  }) => database.mealSource.saveMeal(
    ownerId,
    Meal(
      id: id,
      name: name,
      icon: MealIcon.lunch,
      startsOn: DateTime.utc(2026),
      autoFrom: autoFrom,
      notifiesWhenMarked: notifies,
    ).withVendor(vendorId),
  );

  /// The providers alone, without any screen.
  Future<ProviderContainer> createContainer({
    UserSession session = const SignedIn('1'),
    Stream<UserSession>? changes,
    ProfileRepository? profileRepository,
  }) async {
    when(() => auth.session).thenReturn(session);
    when(() => auth.watchSession())
        .thenAnswer((_) => changes ?? Stream.value(session));
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        authRepositoryProvider.overrideWithValue(auth),
        profileRepositoryProvider.overrideWithValue(
          profileRepository ?? profiles,
        ),
        pictureRemoteDataSourceProvider.overrideWithValue(pictures),
        picturePickerDataSourceProvider.overrideWithValue(picker),
        appDatabaseProvider.overrideWithValue(database),
        backgroundServiceProvider.overrideWithValue(background),
        notificationServiceProvider.overrideWithValue(phone),
        syncRemoteDataSourceProvider.overrideWithValue(server),
        linkOpenerProvider.overrideWithValue((link) async {
          openedLinks.add('$link');
          return true;
        }),
        sharedPreferencesProvider.overrideWithValue(
          await SharedPreferences.getInstance(),
        ),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  Future<void> pump(
    WidgetTester tester, {
    UserSession session = const SignedOut(),
    Stream<UserSession>? changes,
    ProfileRepository? profileRepository,
    bool settle = true,
  }) async {
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final container = await createContainer(
      session: session,
      changes: changes,
      profileRepository: profileRepository,
    );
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
}

extension TapText on WidgetTester {
  Future<void> tapText(String text) async {
    await ensureVisible(find.text(text).last);
    await pump();
    await tap(find.text(text).last);
    await pumpAndSettle();
  }

  /// Checks the payment card that says [text] on home.
  void expectBalance(String amount, String text) => expect(
    find.descendant(
      of: find.widgetWithText(BalanceTile, text),
      matching: find.text(amount),
    ),
    findsOneWidget,
  );

  /// Taps outside of it.
  Future<void> closeSheet() async {
    await tapAt(const Offset(200, 20));
    await pumpAndSettle();
  }

  /// The one that shows, if they slide.
  Future<void> closeBanner() async {
    await tap(find.byTooltip('Close').hitTestable().first);
    await pumpAndSettle();
  }

  /// Keeps one side, when both the account and the phone have meals.
  Future<void> keepMeals(String option) async {
    await tapText(option);
    await tapText('Continue');
    await tapText('Replace');
  }
}

const inAccount = 'The ones in my account';
const onPhone = 'The ones on this phone';
