import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/services/database/db_service.dart';

class PictureDbService extends DbService {
  const PictureDbService(super.db);

  Stream<ProfilePictureRow?> watch(String ownerId) =>
      _pictureOf(ownerId).watchSingleOrNull();

  Future<ProfilePictureRow?> find(String ownerId) =>
      _pictureOf(ownerId).getSingleOrNull();

  SimpleSelectStatement<$ProfilePicturesTable, ProfilePictureRow> _pictureOf(
    String ownerId,
  ) =>
      db.select(db.profilePictures)
        ..where((row) => row.ownerId.equals(ownerId));

  /// Keeps the version, if there is one.
  Future<void> save(
    String ownerId,
    Uint8List? bytes, {
    required bool isUnsent,
  }) => _save(
    ProfilePicturesCompanion.insert(
      ownerId: ownerId,
      bytes: Value(bytes),
      isUnsent: isUnsent,
    ),
  );

  Future<void> saveSynced(
    String ownerId,
    Uint8List bytes, {
    required String? version,
  }) => _save(
    ProfilePicturesCompanion.insert(
      ownerId: ownerId,
      bytes: Value(bytes),
      isUnsent: false,
      version: Value(version),
    ),
  );

  Future<void> _save(ProfilePicturesCompanion picture) =>
      db.into(db.profilePictures).insertOnConflictUpdate(picture);

  Future<void> remove(String ownerId) => (db.delete(
    db.profilePictures,
  )..where((row) => row.ownerId.equals(ownerId))).go();
}
