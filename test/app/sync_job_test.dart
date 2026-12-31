import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_frequency.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_di_providers.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

import 'test_app.dart';

void main() {
  late TestApp app;

  Future<void> noInternet(String request) async =>
      throw const NetworkException();

  Future<void> save({
    bool isOn = true,
    SyncFrequency frequency = SyncFrequency.everyChange,
    Duration? syncedAgo,
  }) async {
    await app.database.customStatement(
      'INSERT INTO sync_accounts (owner_id, is_on, frequency, synced_at) '
      "VALUES ('1', ?, ?, ?)",
      [
        if (isOn) 1 else 0,
        frequency.name,
        if (syncedAgo != null)
          DateTime.now().subtract(syncedAgo).millisecondsSinceEpoch ~/ 1000
        else
          null,
      ],
    );
    await app.addMeal('1');
  }

  setUp(() {
    app = TestApp();
    app.stored.add(asha);
    app.syncReturns(right(asha));
  });

  group('while the app is in memory', () {
    testWidgets('a job is booked until everything is sent', (tester) async {
      await save();
      app.server.before = noInternet;
      await app.pump(tester, session: const SignedIn('1'));
      expect(app.background.booked, const Duration(minutes: 1));

      // Android runs it once there is internet.
      app.server.before = null;
      final isDone = app.background.ask();
      await tester.pumpAndSettle();
      expect(await isDone, isTrue);
      expect(app.server.rows, hasLength(8));
      expect(app.background.booked, isNull);
    });

    testWidgets('the job is asked to come back if it failed', (tester) async {
      await save();
      app.server.before = noInternet;
      await app.pump(tester, session: const SignedIn('1'));

      final isDone = app.background.ask();
      await tester.pumpAndSettle();
      expect(await isDone, isFalse);
    });

    testWidgets('a daily sync is booked for when it is due', (tester) async {
      await save(
        frequency: SyncFrequency.daily,
        syncedAgo: const Duration(hours: 20),
      );
      await app.pump(tester, session: const SignedIn('1'));

      expect(app.background.booked!.inMinutes, closeTo(4 * 60, 1));
      expect(app.server.requests, isEmpty);
    });

    testWidgets('nothing is booked without sync', (tester) async {
      await save(isOn: false);
      app.background.booked = Duration.zero;
      await app.pump(tester, session: const SignedIn('1'));

      expect(app.background.booked, isNull);
    });
  });

  group('without the app', () {
    Future<bool> runJob({UserSession session = const SignedIn('1')}) async {
      final container = await app.createContainer(session: session);
      return container.listen(backgroundSyncProvider.future, (_, _) {}).read();
    }

    test('the job sends what is waiting', () async {
      await save();

      expect(await runJob(), isTrue);
      expect(app.server.rows, hasLength(8));
      expect(app.background.booked, isNull);

      final container = await app.createContainer();
      final runs = await container
          .read(syncRepositoryProvider)
          .watchRuns('1')
          .first;
      expect(runs.single.cause, SyncCause.background);
    });

    test('the job comes back later without internet', () async {
      await save();
      app.server.before = noInternet;

      expect(await runJob(), isFalse);
    });

    test('the job does not come back if that cannot help', () async {
      await save();
      app.server.before = (_) async =>
          throw const UpgradeRequiredException('Update');

      expect(await runJob(), isTrue);
      expect(app.background.booked, isNull);
    });

    test('the job of a day books the one of the next', () async {
      await save(
        frequency: SyncFrequency.daily,
        syncedAgo: const Duration(hours: 25),
      );

      expect(await runJob(), isTrue);
      expect(app.server.requests, isNotEmpty);
      expect(app.background.booked!.inMinutes, closeTo(24 * 60, 1));
    });

    for (final (name, session, isOn, frequency) in [
      ('signed out', const SignedOut(), true, SyncFrequency.everyChange),
      ('sync is off', const SignedIn('1'), false, SyncFrequency.everyChange),
      ('only by hand', const SignedIn('1'), true, SyncFrequency.manual),
    ]) {
      test('the job sends nothing if $name', () async {
        await save(isOn: isOn, frequency: frequency);

        expect(await runJob(session: session), isTrue);
        expect(app.server.requests, isEmpty);
        expect(app.background.booked, isNull);
      });
    }
  });
}
