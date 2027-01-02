import 'dart:async';
import 'dart:developer';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/services/connection/connection_service.dart';
import 'package:meal_mark/features/auth/constants/auth_strings.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';

/// Signs in to Supabase with a Google account.
class AuthRemoteDataSource {
  const AuthRemoteDataSource(this._auth, this._google, this._connection);

  static const _signInTimeout = Duration(seconds: 20);
  static const _signOutTimeout = Duration(seconds: 5);

  final GoTrueClient _auth;
  final GoogleSignIn _google;
  final ConnectionService _connection;

  /// Null when signed out.
  SignedIn? get session => _toSession(_auth.currentUser);

  /// Being offline does not sign anyone out, so refresh errors are ignored.
  Stream<SignedIn?> watchSession() => _auth.onAuthStateChange
      .handleError((_) {}, test: (error) => error is AuthException)
      .map((state) => _toSession(state.session?.user))
      .distinct();

  /// Throws a [NetworkException] without internet.
  Future<void> checkConnection() async {
    if (!await _connection.isOnline()) throw const NetworkException();
  }

  /// Returns without a session if the user closes the account picker.
  Future<void> signInWithGoogle() async {
    // Otherwise Google lets them choose an account first, for nothing.
    await checkConnection();
    try {
      final account = await _google.authenticate();
      final idToken = account.authentication.idToken;
      if (idToken == null) throw const UnknownException();
      await _auth
          .signInWithIdToken(provider: OAuthProvider.google, idToken: idToken)
          .timeout(_signInTimeout);
    } on GoogleSignInException catch (error) {
      log('Google sign-in failed', name: 'auth', error: error);
      if (_messageOf(error) case final message?) throw ServerException(message);
    } on AuthException catch (error) {
      throw _toException(error);
    } on TimeoutException {
      throw const NetworkException();
    }
  }

  /// Null if the user closed the account picker. If Google refuses the app, such
  /// as for its signature, it says canceled too, but then without that word in
  /// the description.
  static String? _messageOf(GoogleSignInException error) {
    final description = (error.description ?? 'cancel').toLowerCase();
    return switch (error.code) {
      GoogleSignInExceptionCode.canceled when description.contains('cancel') =>
        null,
      GoogleSignInExceptionCode.canceled ||
      GoogleSignInExceptionCode.clientConfigurationError ||
      GoogleSignInExceptionCode.providerConfigurationError =>
        AuthStrings.googleRefusedApp,
      _ when description.startsWith('no credential') =>
        AuthStrings.noGoogleAccount,
      _ => AuthStrings.googleSignInFailed,
    };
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
