import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/sync/data/models/sync_row_models.dart';

import 'fake_sync_server.dart';
import 'phone.dart';

const _ravi = 'ravi';

/// Asha and Ravi take turns on one phone.
void main() {
  late FakeSyncServer server;
  late Phone phone;

  /// What the server has of whoever is signed out.
  final copies = <String, Map<SyncKey, SyncedRowModel>?>{};
  late String signedIn;

  /// Returns whether meals came back.
  Future<bool> signIn(String owner) async {
    copies[signedIn] = server.rows;
    server.rows = copies[owner];
    signedIn = owner;
    final result = await phone.sync.openAccount(
      owner,
      cancelled: Completer<void>().future,
    );
    return result.orThrow;
  }

  Future<void> signOut() async =>
      (await phone.guest.moveToGuest(signedIn)).orThrow;

  Future<void> sync() async => (await phone.syncNow(owner: signedIn)).orThrow;

  Future<Set<String>> mealsOf(String owner) async =>
      (await phone.guest.getMealIds(owner)).orThrow;

  setUp(() async {
    copies.clear();
    signedIn = asha;
    server = FakeSyncServer();
    phone = await Phone.create(server);
    addTearDown(phone.database.close);

    expect(await signIn(asha), isFalse);
    await phone.sync.saveSettings(asha, isOn: true);
    await phone.addMeal('lunch', owner: asha, days: 3);
    await sync();
    await signOut();
  });

  test('the account that was used last opens without the server', () async {
    server.requests.clear();
    expect(await signIn(asha), isFalse);
    expect(server.requests, isEmpty);
    expect(await mealsOf(asha), {'lunch'});
  });

  test('an account gets its own meals back after another was used', () async {
    final backup = FakeSyncServer();
    // Ravi has another phone.
    final ravis = await Phone.create(backup);
    addTearDown(ravis.database.close);
    await ravis.sync.saveSettings(asha, isOn: true);
    await ravis.addMeal('dinner', owner: asha);
    await ravis.syncNow();
    copies[_ravi] = backup.rows;

    expect(await signIn(_ravi), isTrue);
    // Both have meals, and Ravi chooses his own.
    (await phone.guest.dismiss()).orThrow;
    await signOut();
    expect(await mealsOf(Guest.id), {'dinner'});

    expect(await signIn(asha), isTrue);
    expect(await mealsOf(asha), {'lunch'});
    // Still to choose from.
    expect(await mealsOf(Guest.id), {'dinner'});
    (await phone.guest.dismiss()).orThrow;
    await sync();
    expect(server.keysOf('meals'), {'lunch'});
    expect(server.keysOf('meal_marks'), hasLength(3));
  });

  test('the same meals go back to the account they came from', () async {
    expect(await signIn(_ravi), isFalse);
    expect(await mealsOf(_ravi), {'lunch'});
    await phone.addMeal('dinner', owner: _ravi);
    await signOut();

    expect(await signIn(asha), isFalse);
    expect(await mealsOf(asha), {'lunch', 'dinner'});
    expect(await mealsOf(Guest.id), isEmpty);
    await sync();
    expect(server.keysOf('meals'), {'lunch', 'dinner'});
    expect(await phone.waiting(), 0);
  });

  test('a provider goes along, even if every meal was removed', () async {
    Future<List<String>> vendorsOf(String owner) async => [
      for (final row
          in await phone.database.select(phone.database.vendors).get())
        if (row.ownerId == owner) row.id,
    ];

    await signIn(asha);
    await phone.run('UPDATE meals SET is_archived = 1');
    await signOut();
    expect(await vendorsOf(Guest.id), ['lunch vendor']);
    await signIn(asha);
    expect(await vendorsOf(asha), ['lunch vendor']);
  });
}
