import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/features/meals/domain/entities/meals_to_keep.dart';

import 'fake_sync_server.dart';
import 'phone.dart';

/// Sync is turned on when this phone and the account both have meals.
void main() {
  late FakeSyncServer server;
  late Phone other;
  late Phone phone;

  Future<void> sync(Phone phone) async =>
      expect(await phone.syncNow(), right<AppFailure, Unit>(unit));

  Future<bool> turnOn({MealsToKeep? keep}) async => (await phone.sync.turnOn(
    asha,
    cancelled: Completer<void>().future,
    keep: keep,
  )).getOrElse((failure) => throw StateError(failure.message));

  Future<void> backUpElsewhere() async {
    await other.sync.saveSettings(asha, isOn: true);
    // More than fit in one request.
    await other.addMeal('dinner', owner: asha, days: 150);
    await sync(other);
  }

  /// Both phones and the server have [meal], and nothing else.
  Future<void> expectOnly(String meal, {required int days}) async {
    await sync(phone);
    await sync(other);
    expect(await other.contents(), await phone.contents());
    expect((await phone.waiting(), await other.waiting()), (0, 0));
    expect(server.keysOf('meals'), {meal});
    expect(server.keysOf('vendors'), {'$meal vendor'});
    expect(server.keysOf('vendor_entries'), {'$meal paid'});
    expect(server.keysOf('meal_marks'), hasLength(days));
    expect(server.keysOf('mark_history'), hasLength(days));
    expect(await phone.meals.getMeals(asha), hasLength(1));
  }

  setUp(() async {
    server = FakeSyncServer();
    other = await Phone.create(server);
    phone = await Phone.create(server);
    addTearDown(other.database.close);
    addTearDown(phone.database.close);
  });

  group('for the first time', () {
    setUp(() async {
      await backUpElsewhere();
      await phone.addMeal('lunch', owner: asha, days: 3);
    });

    test('changes nothing until the user has chosen', () async {
      final before = await phone.contents();

      expect(await turnOn(), isFalse);

      expect(await phone.contents(), before);
      expect(await phone.sync.watchStatus(asha).first, isNull);
    });

    test('with those of the phone deletes the backup', () async {
      final before = await phone.contents();

      expect(await turnOn(keep: MealsToKeep.device), isTrue);

      // The backup never gets here.
      expect(await phone.contents(), before);
      await expectOnly('lunch', days: 3);
    });

    test('with those of the account deletes the ones here', () async {
      final backup = await other.contents();

      expect(await turnOn(keep: MealsToKeep.account), isTrue);

      expect(await phone.contents(), backup);
      await expectOnly('dinner', days: 150);
    });

    test('also after an earlier no, without telling the server what it never '
        'had', () async {
      await phone.sync.saveSettings(asha, isOn: false);
      final rows = server.rows!.length;

      expect(await turnOn(keep: MealsToKeep.account), isTrue);

      expect(await phone.waiting(), 0);
      await expectOnly('dinner', days: 150);
      expect(server.rows, hasLength(rows));
    });

    test('deletes what another phone adds meanwhile, too', () async {
      expect(await turnOn(keep: MealsToKeep.device), isTrue);
      await other.marks.saveMarks([markOf('dinner', 200)]);
      await sync(other);

      await sync(phone);
      await sync(other);
      await expectOnly('lunch', days: 3);
    });
  });

  group('after a try that sent only a part', () {
    setUp(() async {
      expect(await turnOn(), isTrue);
      await phone.addMeal('lunch', owner: asha, days: 150);
      var pushes = 0;
      server.before = (request) async {
        if (request == 'push' && ++pushes == 2) throw const NetworkException();
      };
      await phone.syncNow();
      server.before = null;
      expect(server.keysOf('meals'), {'lunch'});
      expect(await phone.waiting(), isPositive);
      await phone.sync.saveSettings(asha, isOn: false);
      await backUpElsewhere();
    });

    test('keeps all of the phone', () async {
      expect(await turnOn(), isFalse);
      expect(await turnOn(keep: MealsToKeep.device), isTrue);
      await expectOnly('lunch', days: 150);
    });

    test('keeps only what was in the account', () async {
      expect(await turnOn(keep: MealsToKeep.account), isTrue);
      await expectOnly('dinner', days: 150);
    });
  });
}
