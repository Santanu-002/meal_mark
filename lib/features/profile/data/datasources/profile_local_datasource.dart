import 'package:meal_mark/core/database/rows.dart';
import 'package:meal_mark/core/services/database/profile_db_service.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';

/// Keeps each user's profile on this device, with any name not yet sent.
class ProfileLocalDataSource {
  const ProfileLocalDataSource(this._profiles);

  final ProfileDbService _profiles;

  Stream<Profile?> watchProfile(String userId) =>
      _profiles.watch(userId).map((row) => row?._toEntity());

  /// The name chosen on this device that the API does not have yet.
  Future<String?> getUnsentName(String userId) async {
    final row = await _profiles.find(userId);
    return row != null && row.isNameUnsent ? row.displayName : null;
  }

  Future<void> saveUnsentName(String userId, String name) =>
      _profiles.saveUnsentName(userId, name);

  Future<void> removeProfile(String userId) => _profiles.remove(userId);

  /// Gives the guest's name to [userId]. One that they have already stays, unless
  /// it [replaces] that. False if nothing changes for them.
  Future<bool> moveGuestName(String userId, {required bool replaces}) =>
      _profiles.transaction(() async {
        final guest = await _profiles.find(Guest.id);
        final name = guest?.displayName;
        if (name == null) return false;

        await removeProfile(Guest.id);
        final own = await _profiles.find(userId);
        if (own?.displayName != null && !replaces) return false;
        await saveUnsentName(userId, name);
        return true;
      });

  /// Lets the guest go on with the name of [userId].
  Future<void> copyToGuest(String userId) => _profiles.transaction(() async {
    final own = await _profiles.find(userId);
    if (own?.displayName case final name?) await saveUnsentName(Guest.id, name);
  });

  /// Saves the API's [profile], unless the user has chosen another name since
  /// [sentName] was sent.
  Future<void> saveSynced(Profile profile, {required String? sentName}) =>
      _profiles.transaction(() async {
        if (await getUnsentName(profile.id) != sentName) return;
        await _profiles.save(
          ProfileRow(
            id: profile.id,
            email: profile.email,
            displayName: profile.displayName,
            isNameUnsent: false,
          ),
        );
      });
}

extension on ProfileRow {
  Profile _toEntity() =>
      Profile(id: id, email: email, displayName: displayName);
}
