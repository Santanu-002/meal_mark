import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';

abstract interface class AuthRepository {
  UserSession get session;

  /// Emits the session whenever the user signs in or out.
  Stream<UserSession> watchSession();

  /// Fails without internet.
  Future<Result<Unit>> checkConnection();

  /// Succeeds without signing in if the user closes the account picker.
  Future<Result<Unit>> signInWithGoogle();

  Future<Result<Unit>> signOut();

  Future<void> setGuest({required bool isGuest});
}
