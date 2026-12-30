import 'package:meal_mark/core/network/api_client.dart';
import 'package:meal_mark/features/profile/domain/profile.dart';
import 'package:meal_mark/features/profile/domain/profile_repository.dart';

class ApiProfileRepository implements ProfileRepository {
  const ApiProfileRepository(this._api);

  final ApiClient _api;

  @override
  Future<Profile> getProfile() => _api.get('/me', _fromJson);

  static Profile _fromJson(Json json) => Profile(
    id: json['id'] as String,
    email: json['email'] as String?,
    name: json['name'] as String?,
  );
}
