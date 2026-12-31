import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/profile/data/datasources/profile_local_datasource.dart';
import 'package:meal_mark/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';
import 'package:meal_mark/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._remote, this._local);

  final ProfileRemoteDataSource _remote;
  final ProfileLocalDataSource _local;

  @override
  Stream<Profile?> watch(String userId) => _local.watchProfile(userId);

  @override
  Future<void> saveName(String userId, String name) async {
    await _local.saveUnsentName(userId, name);
    if (userId != Guest.id) await _local.removeProfile(Guest.id);
  }

  @override
  Future<bool> moveGuestName(String userId, {required bool replaces}) =>
      _local.moveGuestName(userId, replaces: replaces);

  @override
  Future<void> copyToGuest(String userId) => _local.copyToGuest(userId);

  @override
  Future<Result<Unit>> sync(String userId, {required Future<void> cancelled}) =>
      runCatching(() async {
        final unsentName = await _local.getUnsentName(userId);
        final latest = unsentName == null
            ? await _remote.getProfile(cancelled: cancelled)
            : await _remote.saveName(unsentName, cancelled: cancelled);
        await _local.saveSynced(latest, sentName: unsentName);
        return unit;
      });
}
