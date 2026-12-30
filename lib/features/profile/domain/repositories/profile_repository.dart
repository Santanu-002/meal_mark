import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';

/// Offline first: reads and writes use this device, and [sync] uses the API.
abstract interface class ProfileRepository {
  /// Null until the first [sync] on this device.
  Profile? getLocal(String userId);

  /// Saves on this device. The next [sync] sends it.
  Future<Profile> saveName(Profile profile, String name);

  /// Sends an unsent name, then returns the latest profile.
  Future<Result<Profile>> sync(String userId);
}
