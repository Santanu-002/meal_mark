import 'dart:developer';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/features/auth/constants/auth_strings.dart';

/// Signs in to Supabase with a Google account.
class AuthRemoteDataSource {
  const AuthRemoteDataSource(this._auth, this._google);

  final GoTrueClient _auth;
  final GoogleSignIn _google;

  String? get userId => _auth.currentUser?.id;

  /// Being offline does not sign anyone out, so refresh errors are ignored.
  Stream<String?> watchUserId() => _auth.onAuthStateChange
      .handleError((_) {}, test: (error) => error is AuthException)
      .map((state) => state.session?.user.id)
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
      if (error.code == GoogleSignInExceptionCode.canceled) return;
      log('Google sign-in failed', name: 'auth', error: error);
      throw const ServerException(AuthStrings.googleSignInFailed);
    } on AuthException catch (error) {
      throw _toException(error);
    }
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } on AuthRetryableFetchException {
      // Offline: Supabase has already signed this device out.
    } on AuthException catch (error) {
      throw _toException(error);
    }
    await _google.signOut();
  }

  AppException _toException(AuthException error) {
    if (error is AuthRetryableFetchException) return const NetworkException();
    log('Supabase auth failed', name: 'auth', error: error);
    return const UnknownException();
  }
}
