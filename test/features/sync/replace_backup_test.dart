import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';

import 'fake_sync_server.dart';
import 'phone.dart';

/// What is on this phone goes to an account that has a backup already, or that
/// had it before.
void main() {
  late FakeSyncServer server;
  late Phone other;
  late Phone phone;

  Future<void> sync(Phone phone) async =>
      expect(await phone.syncNow(), right<AppFailure, Unit>(unit));

  Set<String> onServer(String kind) => server.keysOf(kind);

  setUp(() async {
    server = FakeSyncServer();
    other = await Phone.create(server);
    phone = await Phone.create(server);
    addTearDown(other.database.close);
    addTearDown(phone.database.close);
    await other.sync.saveSettings(asha, isOn: true);
    // More than fit in one request.
    await other.addMeal('dinner', owner: asha, days: 150);
    await sync(other);
    await phone.sync.saveSettings(asha, isOn: true);
    await sync(phone);
    await phone.addMeal('lunch', owner: Guest.id, days: 3);
  });

  test('the old backup is deleted, and this one takes its place', () async {
    expect(onServer('meal_marks'), hasLength(150));

    await phone.guest.replaceAccountMeals(asha);
    await sync(phone);

    expect(onServer('meals'), {'lunch'});
    expect(onServer('vendors'), {'lunch vendor'});
    expect(onServer('vendor_entries'), {'lunch paid'});
    expect(onServer('meal_marks'), hasLength(3));
    expect(onServer('mark_history'), hasLength(3));

    // Another phone goes on with the same.
    await sync(other);
    expect(await other.contents(), await phone.contents());
    expect((await phone.waiting(), await other.waiting()), (0, 0));
  });

  test('what another phone marked meanwhile is deleted too', () async {
    await other.marks.saveMarks([markOf('dinner', 200)]);
    await phone.guest.replaceAccountMeals(asha);
    await sync(other);
    await other.marks.saveMarks([markOf('dinner', 201)]);

    await sync(phone);
    expect(onServer('meals'), {'lunch'});
    expect(onServer('meal_marks'), hasLength(3));

    // It still has a mark that it did not send.
    await sync(other);
    await sync(phone);
    expect(await other.contents(), await phone.contents());
    expect(onServer('meal_marks'), hasLength(3));
    expect((await phone.waiting(), await other.waiting()), (0, 0));
  });

  test('what changed while signed out is sent after signing in', () async {
    await phone.guest.dismiss();
    await phone.guest.moveToGuest(asha);
    await phone.marks.saveMarks([
      markOf('dinner', 0).copyWith(status: MarkStatus.skipped),
    ]);

    await phone.guest.moveToEmptyAccount(asha);
    await sync(phone);

    final mark = server.rows![('meal_marks', 'dinner|2027-01-01')]!;
    expect(mark.data!['status'], 'skipped');
    await sync(other);
    expect(await other.contents(), await phone.contents());
  });

  test('another account gets everything, not only what is new', () async {
    await phone.guest.dismiss();
    await phone.guest.moveToGuest(asha);
    await phone.guest.moveToEmptyAccount('bela');
    await phone.sync.saveSettings('bela', isOn: true);

    final rows = (await phone.contents()).values.expand((rows) => rows);
    final status = await phone.sync.watchStatus('bela').first;
    expect(status!.waiting, rows.length);
  });

  test('the guest has nothing left after using the backup', () async {
    final backup = await other.contents();

    await phone.guest.dismiss();
    await sync(phone);

    expect(await phone.contents(), backup);
    expect(onServer('meals'), {'dinner'});
  });
}
