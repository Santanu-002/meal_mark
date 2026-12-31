import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';

/// Keeps each user's profile on this device, with any name not yet sent.
class ProfileLocalDataSource {
  const ProfileLocalDataSource(this._db);

  final AppDatabase _db;

  Stream<Profile?> watchProfile(String userId) =>
      _select(userId).watchSingleOrNull().map((row) => row?._toEntity());

  /// The name chosen on this device that the API does not have yet.
  Future<String?> getUnsentName(String userId) async {
    final row = await _select(userId).getSingleOrNull();
    return row != null && row.isNameUnsent ? row.displayName : null;
  }

  Future<void> saveUnsentName(String userId, String name) => _db
      .into(_db.profiles)
      .insertOnConflictUpdate(
        ProfilesCompanion.insert(
          id: userId,
          displayName: Value(name),
          isNameUnsent: const Value(true),
        ),
      );

  Future<void> removeProfile(String userId) =>
      (_db.delete(_db.profiles)..where((row) => row.id.equals(userId))).go();

  /// Gives the guest's name to [userId]. One that they have already stays, unless
  /// it [replaces] that. False if nothing changes for them.
  Future<bool> moveGuestName(String userId, {required bool replaces}) =>
      _db.transaction(() async {
        final guest = await _select(Guest.id).getSingleOrNull();
        final name = guest?.displayName;
        if (name == null) return false;

        await removeProfile(Guest.id);
        final own = await _select(userId).getSingleOrNull();
        if (own?.displayName != null && !replaces) return false;
        await saveUnsentName(userId, name);
        return true;
      });

  /// Lets the guest go on with the name of [userId].
  Future<void> copyToGuest(String userId) => _db.transaction(() async {
    final own = await _select(userId).getSingleOrNull();
    if (own?.displayName case final name?) await saveUnsentName(Guest.id, name);
  });

  /// Saves the API's [profile], unless the user has chosen another name since
  /// [sentName] was sent.
  Future<void> saveSynced(Profile profile, {required String? sentName}) =>
      _db.transaction(() async {
        if (await getUnsentName(profile.id) != sentName) return;
        await _db
            .into(_db.profiles)
            .insertOnConflictUpdate(
              ProfileRow(
                id: profile.id,
                email: profile.email,
                displayName: profile.displayName,
                isNameUnsent: false,
              ),
            );
      });

  SimpleSelectStatement<$ProfilesTable, ProfileRow> _select(String userId) =>
      _db.select(_db.profiles)..where((row) => row.id.equals(userId));
}

extension on ProfileRow {
  Profile _toEntity() =>
      Profile(id: id, email: email, displayName: displayName);
}
