import 'package:flutter/foundation.dart';

import 'package:meal_mark/core/services/database/picture_db_service.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/profile/data/models/stored_picture.dart';

/// Keeps each user's picture on this device.
class PictureLocalDataSource {
  const PictureLocalDataSource(this._pictures);

  final PictureDbService _pictures;

  Stream<Uint8List?> watchPicture(String ownerId) =>
      _pictures.watch(ownerId).map((row) => row?.bytes).distinct(listEquals);

  Stream<bool> watchIsUnsent(String ownerId) =>
      _pictures.watch(ownerId).map((row) => row?.isUnsent ?? false).distinct();

  Future<StoredPicture?> getPicture(String ownerId) async {
    final row = await _pictures.find(ownerId);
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
      _pictures.save(ownerId, bytes, isUnsent: true);

  /// Saves the picture that the account has now, or null if it has none. It
  /// takes the place of [replaced], unless the user has changed that meanwhile.
  Future<void> saveSynced(
    String ownerId,
    Uint8List? bytes, {
    required String? version,
    required StoredPicture? replaced,
  }) => _pictures.transaction(() async {
    if (await getPicture(ownerId) != replaced) return;
    if (bytes == null) return _pictures.remove(ownerId);
    await _pictures.saveSynced(ownerId, bytes, version: version);
  });

  /// Gives the guest's picture to [ownerId]. One that they have already stays,
  /// unless it [replaces] that.
  Future<void> moveGuestPicture(
    String ownerId, {
    required bool replaces,
  }) => _pictures.transaction(() async {
    final guest = await getPicture(Guest.id);
    if (guest == null) return;
    await _pictures.remove(Guest.id);

    final own = await getPicture(ownerId);
    if (replaces) {
      // Without a picture, the guest only removed the account's if this
      // device had it.
      if (guest.bytes == null && own == null) return;
      await _pictures.save(ownerId, guest.bytes, isUnsent: true);
    } else if (guest.bytes != null && own?.bytes == null) {
      // The account may have one that this device does not know. If the user
      // removed that here, this one replaces it.
      await _pictures.save(ownerId, guest.bytes, isUnsent: own != null);
    }
  });

  /// Marks the picture of [ownerId] as one to send, also if it was removed, or
  /// as one that only stays if the account has none.
  Future<void> resolve(String ownerId, {required bool replaces}) =>
      _pictures.transaction(() async {
        final own = await getPicture(ownerId);
        if (own == null) return;
        if (replaces) return _pictures.save(ownerId, own.bytes, isUnsent: true);
        // Without the version, as the account may have that one still.
        await _pictures.remove(ownerId);
        if (own.bytes != null) {
          await _pictures.save(ownerId, own.bytes, isUnsent: false);
        }
      });

  /// Copies an account's picture to guest on this device before sign-out so the
  /// user keeps seeing it locally.
  Future<void> copyToGuest(String ownerId) => _pictures.transaction(() async {
    if (ownerId == Guest.id) return;
    final own = await getPicture(ownerId);
    if (own?.bytes == null) return;
    await _pictures.save(Guest.id, own!.bytes, isUnsent: true);
  });
}
