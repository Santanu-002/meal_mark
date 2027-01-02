import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';

/// Moves what a guest saved on this device to an account, and deletes what the
/// user does not want to go on with.
abstract interface class GuestMealsRepository {
  /// Moves the guest's meals, unless the account already has some.
  Future<Result<Unit>> moveToEmptyAccount(String userId);

  /// Moves the account's meals back to guest on this device after sign-out.
  Future<Result<Unit>> moveToGuest(String userId);

  /// The IDs of the meals [ownerId] has now.
  Future<Result<Set<String>>> getMealIds(String ownerId);

  /// Whether the guest has or had a meal with one of these [ids].
  Future<Result<bool>> hasAny(Set<String> ids);

  /// Deletes everything [ownerId] has on this device, with its marks, history and
  /// payments.
  Future<Result<Unit>> delete(String ownerId);

  /// Whether the guest still has meals, because the account had some too.
  Stream<bool> watchHasMeals();

  /// Deletes everything the account has, on the server too if it syncs, and moves
  /// what the guest has in.
  Future<Result<Unit>> replaceAccountMeals(String userId);

  /// Deletes everything the guest has.
  Future<Result<Unit>> dismiss();
}
