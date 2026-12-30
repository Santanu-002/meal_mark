import 'package:meal_mark/features/profile/domain/profile.dart';

abstract interface class ProfileRepository {
  Future<Profile> getProfile();
}
