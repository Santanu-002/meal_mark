import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart' show listEquals;

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/profile/data/models/stored_picture.dart';

/// Keeps each user's picture on this device.
class PictureLocalDataSource {
  const PictureLocalDataSource(this._db);

  final AppDatabase _db;

  Stream<Uint8List?> watchPicture(String ownerId) =>
      _select(ownerId)
          .watchSingleOrNull()
          .map((row) => row?.bytes)
          .distinct(listEquals);

  Stream<bool> watchIsUnsent(String ownerId) =>
      _select(ownerId)
          .watchSingleOrNull()
          .map((row) => row?.isUnsent ?? false)
          .distinct();

  Future<StoredPicture?> getPicture(String ownerId) async {
    final row = await _select(ownerId).getSingleOrNull();
    return row == null
        ? null
        : StoredPicture(
            bytes: row.bytes,
            isUnsent: row.isUnsent,
            version: row.version,
          );
  }

  /// Saves what the user chose, or null if they removed it.
  Future<void> saveUnsent(String ownerId, Uint8List? bytes) =>
      _save(ownerId, bytes, isUnsent: true);

  /// Saves the picture that the account has now, or null if it has none. It
  /// takes the place of [replaced], unless the user has changed that meanwhile.
  Future<void> saveSynced(
    String ownerId,
    Uint8List? bytes, {
    required String? version,
    required StoredPicture? replaced,
  }) => _db.transaction(() async {
    if (await getPicture(ownerId) != replaced) return;
    if (bytes == null) return _remove(ownerId);
    await _db
        .into(_db.profilePictures)
        .insertOnConflictUpdate(
          ProfilePicturesCompanion.insert(
            ownerId: ownerId,
            bytes: Value(bytes),
            isUnsent: false,
            version: Value(version),
          ),
        );
  });

  /// Gives the guest's picture to [ownerId]. One that they have already stays,
  /// unless it [replaces] that.
  Future<void> moveGuestPicture(
    String ownerId, {
    required bool replaces,
  }) => _db.transaction(() async {
    final guest = await getPicture(Guest.id);
    if (guest == null) return;
    await _remove(Guest.id);

    final own = await getPicture(ownerId);
    if (replaces) {
      // Without a picture, the guest only removed the account's if this
      // device had it.
      if (guest.bytes == null && own == null) return;
      await _save(ownerId, guest.bytes, isUnsent: true);
    } else if (guest.bytes != null && own?.bytes == null) {
      // The account may have one that this device does not know. If the user
      // removed that here, this one replaces it.
      await _save(ownerId, guest.bytes, isUnsent: own != null);
    }
  });

  /// Marks the picture of [ownerId] as one to send, also if it was removed, or
  /// as one that only stays if the account has none.
  Future<void> resolve(String ownerId, {required bool replaces}) =>
      _db.transaction(() async {
        final own = await getPicture(ownerId);
        if (own == null) return;
        if (replaces) return _save(ownerId, own.bytes, isUnsent: true);
        // Without the version, as the account may have that one still.
        await _remove(ownerId);
        if (own.bytes != null) await _save(ownerId, own.bytes, isUnsent: false);
      });

  /// Copies an account's picture to guest on this device before sign-out so the
  /// user keeps seeing it locally.
  Future<void> copyToGuest(String ownerId) => _db.transaction(() async {
    if (ownerId == Guest.id) return;
    final own = await getPicture(ownerId);
    if (own?.bytes == null) return;
    await _save(Guest.id, own!.bytes, isUnsent: true);
  });

  /// Keeps the version, if there is one.
  Future<void> _save(
    String ownerId,
    Uint8List? bytes, {
    required bool isUnsent,
  }) => _db
      .into(_db.profilePictures)
      .insertOnConflictUpdate(
        ProfilePicturesCompanion.insert(
          ownerId: ownerId,
          bytes: Value(bytes),
          isUnsent: isUnsent,
        ),
      );

  Future<void> _remove(String ownerId) => (_db.delete(
    _db.profilePictures,
  )..where((row) => row.ownerId.equals(ownerId))).go();

  SimpleSelectStatement<$ProfilePicturesTable, ProfilePictureRow> _select(
    String ownerId,
  ) =>
      _db.select(_db.profilePictures)
        ..where((row) => row.ownerId.equals(ownerId));
}
