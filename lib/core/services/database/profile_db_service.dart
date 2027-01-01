import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/services/database/db_service.dart';

class ProfileDbService extends DbService {
  const ProfileDbService(super.db);

  Stream<ProfileRow?> watch(String userId) =>
      _profileOf(userId).watchSingleOrNull();

  Future<ProfileRow?> find(String userId) =>
      _profileOf(userId).getSingleOrNull();

  SimpleSelectStatement<$ProfilesTable, ProfileRow> _profileOf(String userId) =>
      db.select(db.profiles)..where((row) => row.id.equals(userId));

  Future<void> save(ProfileRow profile) =>
      db.into(db.profiles).insertOnConflictUpdate(profile);

  /// Keeps the email, if there is one.
  Future<void> saveUnsentName(String userId, String name) => db
      .into(db.profiles)
      .insertOnConflictUpdate(
        ProfilesCompanion.insert(
          id: userId,
          displayName: Value(name),
          isNameUnsent: const Value(true),
        ),
      );

  Future<void> remove(String userId) =>
      (db.delete(db.profiles)..where((row) => row.id.equals(userId))).go();
}
