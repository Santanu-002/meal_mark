import 'dart:async';
import 'dart:developer';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/features/auth/constants/auth_strings.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';

/// Signs in to Supabase with a Google account.
class AuthRemoteDataSource {
  const AuthRemoteDataSource(this._auth, this._google);

  static const _signOutTimeout = Duration(seconds: 5);

  final GoTrueClient _auth;
  final GoogleSignIn _google;

  /// Null when signed out.
  SignedIn? get session => _toSession(_auth.currentUser);

  /// Being offline does not sign anyone out, so refresh errors are ignored.
  Stream<SignedIn?> watchSession() => _auth.onAuthStateChange
      .handleError((_) {}, test: (error) => error is AuthException)
      .map((state) => _toSession(state.session?.user))
      .distinct();

  Future<void> signInWithGoogle() async {
    try {
      final account = await _google.authenticate();
      final idToken = account.authentication.idToken;
      if (idToken == null) throw const UnknownException();
      await _auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
      );
    } on GoogleSignInException catch (error) {
      // Logged even when canceled, as Google reports some setup errors that way.
      log('Google sign-in failed', name: 'auth', error: error);
      if (error.code == GoogleSignInExceptionCode.canceled) return;
      throw const ServerException(AuthStrings.googleSignInFailed);
    } on AuthException catch (error) {
      throw _toException(error);
    }
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut().timeout(_signOutTimeout);
    } on AuthRetryableFetchException {
      // Offline: Supabase has already signed this device out.
    } on TimeoutException {
      // The same, on a poor connection.
    } on AuthException catch (error) {
      throw _toException(error);
    }
    await _google.signOut();
  }

  SignedIn? _toSession(User? user) => user == null
      ? null
      : SignedIn(
          user.id,
          googleName: user.userMetadata?['full_name'] as String?,
        );

  AppException _toException(AuthException error) {
    if (error is AuthRetryableFetchException) return const NetworkException();
    log('Supabase auth failed', name: 'auth', error: error);
    return const UnknownException();
  }
}
