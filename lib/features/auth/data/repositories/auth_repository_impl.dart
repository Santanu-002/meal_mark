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
  UserSession get session => _remote.session ?? _withoutAccount;

  @override
  Stream<UserSession> watchSession() =>
      _remote.watchSession().map((session) => session ?? _withoutAccount);

  @override
  Future<Result<Unit>> signInWithGoogle() => runCatching(() async {
    await _remote.signInWithGoogle();
    // Once they sign out, they are not a guest again.
    if (_remote.session != null) await setGuest(isGuest: false);
    return unit;
  });

  @override
  Future<Result<Unit>> signOut() => runCatching(() async {
    // Mark as guest BEFORE signing out so Supabase's auth event never emits
    // SignedOut and flashes the Welcome screen.
    await setGuest(isGuest: true);
    await _remote.signOut();
    return unit;
  });

  @override
  Future<void> setGuest({required bool isGuest}) =>
      _local.setGuest(isGuest: isGuest);

  UserSession get _withoutAccount =>
      _local.isGuest ? const Guest() : const SignedOut();
}
