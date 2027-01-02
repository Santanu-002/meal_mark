import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meal_mark/core/services/preferences/app_preferences.dart';
import 'package:meal_mark/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:meal_mark/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:meal_mark/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';

class MockRemote extends Mock implements AuthRemoteDataSource {}

void main() {
  test('remembers a guest until they sign in', () async {
    SharedPreferences.setMockInitialValues({});
    final remote = MockRemote();
    final repository = AuthRepositoryImpl(
      remote,
      AuthLocalDataSource(
        AppPreferences(await SharedPreferences.getInstance()),
      ),
    );
    expect(repository.session, const SignedOut());

    await repository.setGuest(isGuest: true);
    expect(repository.session, const Guest());

    when(() => remote.session).thenReturn(const SignedIn('1'));
    expect(repository.session, const SignedIn('1'));
  });

  test('goes on as a guest if the server ends the session', () async {
    SharedPreferences.setMockInitialValues({});
    final remote = MockRemote();
    final repository = AuthRepositoryImpl(
      remote,
      AuthLocalDataSource(
        AppPreferences(await SharedPreferences.getInstance()),
      ),
    );
    when(remote.signInWithGoogle).thenAnswer((_) async {});
    when(() => remote.session).thenReturn(const SignedIn('1'));
    await repository.signInWithGoogle();

    when(() => remote.session).thenReturn(null);
    expect(repository.session, const Guest());
  });

  test('a guest who signs in continues as a guest after signing out', () async {
    SharedPreferences.setMockInitialValues({'is_guest': true});
    final remote = MockRemote();
    final repository = AuthRepositoryImpl(
      remote,
      AuthLocalDataSource(
        AppPreferences(await SharedPreferences.getInstance()),
      ),
    );
    when(remote.signInWithGoogle).thenAnswer((_) async {});
    when(remote.signOut).thenAnswer((_) async {});

    // They closed the account picker.
    await repository.signInWithGoogle();
    expect(repository.session, const Guest());

    when(() => remote.session).thenReturn(const SignedIn('1'));
    await repository.signInWithGoogle();
    when(() => remote.session).thenReturn(null);
    await repository.signOut();
    expect(repository.session, const Guest());
  });

  test('sets guest before remote sign-out so SignedOut never emits', () async {
    SharedPreferences.setMockInitialValues({'is_guest': false});
    final remote = MockRemote();
    final repository = AuthRepositoryImpl(
      remote,
      AuthLocalDataSource(
        AppPreferences(await SharedPreferences.getInstance()),
      ),
    );
    UserSession? sessionDuringSignOut;
    when(() => remote.session).thenReturn(null);
    when(remote.signOut).thenAnswer((_) async {
      sessionDuringSignOut = repository.session;
    });

    await repository.signOut();

    expect(sessionDuringSignOut, const Guest());
    expect(repository.session, const Guest());
  });
}
