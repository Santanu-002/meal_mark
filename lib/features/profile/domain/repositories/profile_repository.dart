import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';

/// Offline first: reads and writes use this device, and [sync] uses the API.
abstract interface class ProfileRepository {
  /// Emits the profile on this device now and on every change. Null until the
  /// first [sync], and for a guest until they give a name.
  Stream<Profile?> watch(String userId);

  /// Saves on this device. The next [sync] sends it, except for a guest. Once
  /// an account has a name, the guest's is forgotten.
  Future<void> saveName(String userId, String name);

  /// Gives the guest's name to an account, and the next [sync] sends it. If the
  /// account has a name already, that stays unless the guest's [replaces] it.
  /// False if nothing changes for the account.
  Future<bool> moveGuestName(String userId, {required bool replaces});

  /// Copies an account's name to the guest on this device before sign-out.
  Future<void> copyToGuest(String userId);

  /// Sends an unsent name, then saves the latest profile on this device.
  /// Stops when [cancelled] completes, as the user or their name has changed.
  Future<Result<Unit>> sync(String userId, {required Future<void> cancelled});
}
