import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_frequency.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';

import 'fake_sync_server.dart';
import 'phone.dart';

void main() {
  late FakeSyncServer server;
  late Phone phone;

  Future<void> addMeal(Phone phone) async {
    await phone.run(
      'INSERT INTO meals (id, owner_id, name, icon, position, half_plates, '
      "starts_on, is_blank_not_taken) VALUES ('lunch', 'asha', 'Lunch', 'lunch', 0, 2, '2027-01-01', 0)",
    );
    for (var day = 1; day <= 7; day++) {
      await phone.run(
        "INSERT INTO meal_days (meal_id, weekday, minute, is_off) VALUES ('lunch', ?, 60, 0)",
        [day],
      );
    }
  }

  Future<void> mark(
    Phone phone,
    MarkStatus status, {
    int day = 12,
    bool isAutomatic = false,
  }) async {
    final mark = MealMark(
      mealId: 'lunch',
      date: DateTime.utc(2027, 1, day),
      status: status,
      halfPlates: 2,
      isAutomatic: isAutomatic,
    );
    if (isAutomatic) {
      await phone.markSource.saveAutomaticMarks([mark]);
    } else {
      await phone.marks.saveMarks([mark]);
    }
    // The later change has to have a later time.
    await Future<void>.delayed(const Duration(milliseconds: 2));
  }

  Future<List<String>> marksOf(Phone phone) async => [
    for (final row
        in await phone.database.select(phone.database.mealMarks).get())
      row.status,
  ];

  Future<Phone> newPhone({bool isOn = true}) async {
    final phone = await Phone.create(server);
    addTearDown(phone.database.close);
    if (isOn) await phone.sync.saveSettings(asha, isOn: true);
    return phone;
  }

  Future<void> expectSame(Phone one, Phone other) async {
    expect(await one.contents(), await other.contents());
    expect((await one.waiting(), await other.waiting()), (0, 0));
  }

  setUp(() async {
    server = FakeSyncServer();
    phone = await newPhone();
  });

  test('brings what was there before sync was on to another phone', () async {
    final old = await newPhone(isOn: false);
    await addMeal(old);
    await mark(old, MarkStatus.eaten);
    await old.sync.saveSettings(asha, isOn: true);

    expect((await old.syncNow()).isRight(), isTrue);
    expect((await phone.syncNow()).isRight(), isTrue);

    expect(await marksOf(phone), ['eaten']);
    await expectSame(old, phone);
  });

  test('saves a page whose rows come before the ones they refer to', () async {
    await addMeal(phone);
    await phone.syncNow();
    // Now the meal has a higher number than its days.
    await phone.run("UPDATE meals SET name = 'Dinner'");
    await phone.syncNow();

    server.pageSize = 3;
    final other = await newPhone();
    expect((await other.syncNow()).isRight(), isTrue);

    await expectSame(phone, other);
  });

  test('passes on a mark that was removed', () async {
    final other = await newPhone();
    await addMeal(phone);
    await phone.run(
      "INSERT INTO meal_marks (meal_id, date, status, half_plates) VALUES ('lunch', '2027-01-12', 'planned', 4)",
    );
    await phone.syncNow();
    await other.syncNow();
    expect(await marksOf(other), ['planned']);

    await phone.run('DELETE FROM meal_marks');
    await phone.syncNow();
    await other.syncNow();

    expect(await marksOf(other), isEmpty);
    await expectSame(phone, other);
  });

  group('two phones that change the same mark without internet', () {
    late Phone other;

    setUp(() async {
      other = await newPhone();
      await addMeal(phone);
      await phone.syncNow();
      await other.syncNow();
    });

    Future<void> syncBoth() async {
      await other.syncNow();
      await phone.syncNow();
      await other.syncNow();
      await expectSame(phone, other);
    }

    test('keep what was done by hand', () async {
      await mark(phone, MarkStatus.skipped);
      await mark(other, MarkStatus.eaten, isAutomatic: true);
      await syncBoth();

      expect(await marksOf(phone), ['skipped']);
      // Both are explained.
      final history = await phone.marks
          .watchHistory(asha, DateTime.utc(2027, 1, 12))
          .first;
      expect(history, hasLength(2));
    });

    test('keep the later change', () async {
      await mark(phone, MarkStatus.skipped);
      await mark(other, MarkStatus.eaten);
      await syncBoth();

      expect(await marksOf(phone), ['eaten']);
    });

    test('mark it automatically once', () async {
      await mark(phone, MarkStatus.eaten, isAutomatic: true);
      await mark(other, MarkStatus.eaten, isAutomatic: true);
      await syncBoth();

      final history = await phone.marks
          .watchHistory(asha, DateTime.utc(2027, 1, 12))
          .first;
      expect(history, hasLength(1));
    });

    test('drop an automatic mark on what the other had off', () async {
      await phone.holidays.saveRule(
        asha,
        HolidayRule(
          id: 'away',
          dates: HolidayDates.range(
            from: DateTime.utc(2027, 1, 10),
            to: DateTime.utc(2027, 1, 12),
          ),
        ),
      );
      await mark(other, MarkStatus.eaten, isAutomatic: true);
      await mark(other, MarkStatus.eaten, day: 13, isAutomatic: true);
      await phone.syncNow();
      await syncBoth();

      final rows = await phone.database.select(phone.database.mealMarks).get();
      expect(rows.map((row) => row.date.day), [13]);
    });
  });

  test('keeps marks from before this phone had those days off', () async {
    await addMeal(phone);
    await phone.syncNow();
    final other = await newPhone();
    await other.syncNow();
    await mark(phone, MarkStatus.eaten, isAutomatic: true);
    // From now on, but the plan does not remember what it was before.
    await phone.run('UPDATE meal_days SET is_off = 1');
    await other.run("UPDATE meals SET name = 'Tiffin'");
    await other.syncNow();
    await phone.syncNow();

    expect(await marksOf(phone), ['eaten']);
  });

  test('a change made while it syncs is sent too', () async {
    await addMeal(phone);
    server.before = (request) async {
      if (request != 'push') return;
      server.before = null;
      await phone.run("UPDATE meals SET name = 'Dinner'");
    };
    await phone.syncNow();

    expect(server.rows![('meals', 'lunch')]!.data!['name'], 'Dinner');
    expect(await phone.waiting(), 0);
  });

  test('sends again when the answer was lost, without a new version', () async {
    await addMeal(phone);
    server.after = (request) async {
      if (request == 'push') throw const NetworkException();
    };
    expect(
      (await phone.syncNow()).getLeft().toNullable(),
      const NetworkFailure(),
    );
    expect(await phone.waiting(), 8);

    server.after = null;
    final revisions = server.rows!.values.map((row) => row.revision).toList();
    await phone.syncNow();

    expect(await phone.waiting(), 0);
    expect(server.rows!.values.map((row) => row.revision), revisions);
  });

  test('a meal without all its days yet has them off', () async {
    await addMeal(phone);
    await phone.run('DELETE FROM meal_days WHERE weekday > 2');

    final meal = (await phone.meals.getMeals(asha)).single;
    expect(meal.days.map((day) => day.isOff), [
      false,
      false,
      ...List.filled(5, true),
    ]);
  });

  test('sets aside only what the server refuses', () async {
    await addMeal(phone);
    server.refused.add('lunch|3');
    expect((await phone.syncNow()).isRight(), isTrue);

    final status = (await phone.sync.watchStatus(asha).first)!;
    expect((status.waiting, status.refused), (1, 1));
    expect(server.rows, hasLength(7));

    server.refused.clear();
    await phone.syncNow();
    expect(await phone.waiting(), 0);
  });

  test('starts again if the copy on the server is gone', () async {
    await addMeal(phone);
    await phone.syncNow();
    server.rows = null;

    await phone.syncNow();

    expect(server.rows, hasLength(8));
    expect(await phone.waiting(), 0);
  });

  group('does not sync', () {
    setUp(() => addMeal(phone));

    test('someone who was never asked, or said no', () async {
      final other = await newPhone(isOn: false);
      await other.syncNow();
      await phone.sync.saveSettings(asha, isOn: false);
      await phone.syncNow();

      expect(server.requests, isEmpty);
      // Kept for later.
      expect(await phone.waiting(), 8);
    });

    test('by itself, if only the user may', () async {
      await phone.sync.saveSettings(
        asha,
        isOn: true,
        frequency: SyncFrequency.manual,
      );
      await phone.syncNow(cause: SyncCause.change);
      expect(server.requests, isEmpty);

      await phone.syncNow();
      expect(server.requests, isNotEmpty);
    });

    test('twice at the same time', () async {
      await Future.wait([phone.syncNow(), phone.syncNow()]);

      // The second one waits, and then has nothing left to send.
      expect(server.requests, ['pull', 'start', 'push', 'pull']);
    });

    test('any further once it is turned off', () async {
      server.before = (request) async {
        if (request == 'start') {
          await phone.sync.saveSettings(asha, isOn: false);
        }
      };
      expect((await phone.syncNow()).isRight(), isTrue);

      expect(server.requests, ['pull', 'start']);
      expect(await phone.waiting(), 8);
    });

    test('any further once the user signs out', () async {
      final signedOut = Completer<void>();
      server.before = (request) async {
        if (request == 'start') signedOut.complete();
      };
      expect(
        (await phone.syncNow(cancelled: signedOut.future)).isRight(),
        isTrue,
      );

      expect(server.requests, ['pull', 'start']);
    });
  });

  test('a sync that was killed does not block the next for long', () async {
    await phone.run('UPDATE sync_accounts SET reserved_until = ?', [
      DateTime.now().millisecondsSinceEpoch ~/ 1000 - 1,
    ]);
    await phone.syncNow();

    expect(server.requests, isNotEmpty);
  });

  group('the log', () {
    Future<List<SyncRun>> log() => phone.sync.watchRuns(asha).first;

    test('says how much was sent and received', () async {
      await addMeal(phone);
      await phone.syncNow();

      final run = (await log()).single;
      expect((run.cause, run.attempt), (SyncCause.byHand, 1));
      expect((run.sent, run.received, run.error), (8, 0, null));
      expect(run.finishedAt, isNotNull);
      expect((await phone.sync.watchStatus(asha).first)!.syncedAt, isNotNull);
    });

    test('says what went wrong, and when it is tried again', () async {
      server.before = (_) => throw const NetworkException();
      final before = DateTime.now();
      await phone.syncNow(cause: SyncCause.timer, attempt: 2);

      final run = (await log()).single;
      expect(run.error, const NetworkFailure().message);
      expect(
        run.retryAt!.difference(before).inSeconds,
        inInclusiveRange(59, 62),
      );
    });

    test('does not promise to try again when that cannot help', () async {
      server.before = (_) => throw const UpgradeRequiredException('Update');
      await phone.syncNow();

      expect((await log()).single.error, 'Update');
      expect((await log()).single.retryAt, isNull);
    });

    test(
      'leaves out openings with nothing new, and keeps the last 50',
      () async {
        await phone.syncNow(cause: SyncCause.opened);
        expect(await log(), isEmpty);

        for (var i = 0; i < 52; i++) {
          await phone.syncNow();
        }
        expect(await log(), hasLength(50));
      },
    );
  });
}
