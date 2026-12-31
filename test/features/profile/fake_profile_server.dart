import 'package:meal_mark/core/common/mixins/base_remote_datasource.dart';
import 'package:meal_mark/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';

/// Keeps the name of each account, as the API does.
class FakeProfileServer
    with BaseRemoteDataSource
    implements ProfileRemoteDataSource {
  final names = <String, String>{};

  /// Whose token the requests carry.
  String userId = '1';

  @override
  Future<Profile> getProfile({required Future<void> cancelled}) async =>
      Profile(id: userId, displayName: names[userId]);

  @override
  Future<Profile> saveName(
    String name, {
    required Future<void> cancelled,
  }) async {
    names[userId] = name;
    return getProfile(cancelled: cancelled);
  }
}
