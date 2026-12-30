import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:meal_mark/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remote, this._local);

  final AuthRemoteDataSource _remote;
  final AuthLocalDataSource _local;

  @override
  UserSession get session => _sessionOf(_remote.userId);

  @override
  Stream<UserSession> watchSession() => _remote.watchUserId().map(_sessionOf);

  @override
  Future<Result<Unit>> signInWithGoogle() =>
      runCatching(() => _remote.signInWithGoogle().then((_) => unit));

  @override
  Future<Result<Unit>> signOut() =>
      runCatching(() => _remote.signOut().then((_) => unit));

  @override
  Future<void> setGuest({required bool isGuest}) =>
      _local.setGuest(isGuest: isGuest);

  UserSession _sessionOf(String? userId) {
    if (userId != null) return SignedIn(userId);
    return _local.isGuest ? const Guest() : const SignedOut();
  }
}
