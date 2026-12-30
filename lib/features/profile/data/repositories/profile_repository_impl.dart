import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/profile/data/datasources/profile_local_datasource.dart';
import 'package:meal_mark/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';
import 'package:meal_mark/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._remote, this._local);

  final ProfileRemoteDataSource _remote;
  final ProfileLocalDataSource _local;

  @override
  Profile? getLocal(String userId) => _local.getProfile(userId);

  @override
  Future<Profile> saveName(Profile profile, String name) async {
    final renamed = profile.copyWith(displayName: name);
    await _local.saveUnsent(renamed);
    return renamed;
  }

  @override
  Future<Result<Profile>> sync(String userId) => runCatching(() async {
    final unsentName = _local.getUnsentName(userId);
    final latest = unsentName == null
        ? await _remote.getProfile()
        : await _remote.saveName(unsentName);

    // A name saved while waiting is newer than the API's answer.
    if (_local.getUnsentName(userId) != unsentName) {
      return _local.getProfile(userId)!;
    }
    await _local.saveSynced(latest);
    return latest;
  });
}
