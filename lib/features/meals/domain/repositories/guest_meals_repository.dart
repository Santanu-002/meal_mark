import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';

/// Moves what a guest saved on this device to an account.
abstract interface class GuestMealsRepository {
  /// Moves the guest's meals, unless the account already has some.
  Future<Result<Unit>> moveToEmptyAccount(String userId);

  /// Whether the guest still has meals, because the account had some too.
  Stream<bool> watchHasMeals();

  /// Archives the account's meals and moves the guest's in.
  Future<Result<Unit>> replaceAccountMeals(String userId);

  /// Archives the guest's meals.
  Future<Result<Unit>> dismiss();
}
