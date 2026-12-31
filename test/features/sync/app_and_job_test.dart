import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_frequency.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';

import 'fake_sync_server.dart';
import 'phone.dart';

/// The user opens the app while the phone's job is syncing. Each has its own
/// connection to the same database.
void main() {
  late FakeSyncServer server;
  late Phone app;
  late Phone job;

  Future<void> addMeal(Phone phone, String name) => phone.meals.saveMeal(
    asha,
    Meal(
      id: name,
      name: name,
      icon: MealIcon.lunch,
      startsOn: DateTime.utc(2027),
    ),
  );

  setUp(() async {
    final folder = await Directory.systemTemp.createTemp('meal_mark_test');
    server = FakeSyncServer();
    final file = File('${folder.path}/phone.db');
    app = await Phone.create(server, file: file);
    // Creates the tables first.
    await app.sync.saveSettings(asha, isOn: true);
    job = await Phone.create(server, file: file);
    addTearDown(() async {
      await app.database.close();
      await job.database.close();
      await folder.delete(recursive: true);
    });

    final other = await Phone.create(server);
    addTearDown(other.database.close);
    await other.sync.saveSettings(asha, isOn: true);
    await addMeal(other, 'Dinner');
    await other.syncNow();
    server.requests.clear();
  });

  test('they take turns, and the app shows what the job got', () async {
    // What a screen shows that was open all the time.
    final bothMeals = app.meals
        .watchMeals(asha)
        .map((meals) => {for (final meal in meals) meal.name})
        .firstWhere((names) => names.length == 2);
    final isPulling = Completer<void>();
    final mayGoOn = Completer<void>();
    server.before = (_) {
      if (!isPulling.isCompleted) isPulling.complete();
      return mayGoOn.future;
    };

    final jobRun = job.syncNow(cause: SyncCause.background);
    await isPulling.future;
    final appRun = app.syncNow(cause: SyncCause.opened);
    // The user does not wait for either.
    await addMeal(app, 'Lunch');
    expect(server.requests, ['pull']);
    mayGoOn.complete();

    expect(await jobRun, right<AppFailure, Unit>(unit));
    expect(await appRun, right<AppFailure, Unit>(unit));
    expect(await bothMeals, {'Dinner', 'Lunch'});
    expect(await app.waiting(), 0);
    expect(server.rows, hasLength(16));
  });

  test('the app shows what the job got before the app synced', () async {
    final names = <String>[];
    final screen = app.meals
        .watchMeals(asha)
        .listen((meals) => names.addAll(meals.map((meal) => meal.name)));
    addTearDown(screen.cancel);
    await app.meals.watchMeals(asha).first;
    // So the app has nothing to do itself when the user returns to it.
    await job.sync.saveSettings(
      asha,
      isOn: true,
      frequency: SyncFrequency.daily,
    );

    await job.syncNow(cause: SyncCause.background);
    server.requests.clear();
    await app.syncNow(cause: SyncCause.opened);
    await pumpEventQueue();

    expect(server.requests, isEmpty);
    expect(names, ['Dinner']);
  });

  test('saving never fails because the other saves too', () async {
    await Future.wait([
      for (var i = 0; i < 40; i++) ...[
        addMeal(app, 'Meal $i'),
        addMeal(job, 'Job $i'),
      ],
      job.syncNow(cause: SyncCause.background),
    ]);
    await app.syncNow();

    expect(await app.meals.getMeals(asha), hasLength(81));
    expect(await app.waiting(), 0);
  });
}
