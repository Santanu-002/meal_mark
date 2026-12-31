import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';

/// Moves what a guest saved on this device to an account, and deletes or puts
/// away meals the user does not want to go on with.
abstract interface class GuestMealsRepository {
  /// Moves the guest's meals, unless the account already has some.
  Future<Result<Unit>> moveToEmptyAccount(String userId);

  /// Moves the account's meals back to guest on this device after sign-out.
  Future<Result<Unit>> moveToGuest(String userId);

  /// The IDs of the meals [ownerId] has now.
  Future<Result<Set<String>>> getMealIds(String ownerId);

  /// Archives the meals and vendors of [ownerId], or [only] those with these
  /// IDs.
  Future<Result<Unit>> archive(String ownerId, {Set<String>? only});

  /// Whether the guest still has meals, because the account had some too.
  Stream<bool> watchHasMeals();

  /// Deletes everything the account has, on the server too if it syncs, and moves
  /// what the guest has in.
  Future<Result<Unit>> replaceAccountMeals(String userId);

  /// Deletes everything the guest has.
  Future<Result<Unit>> dismiss();
}
