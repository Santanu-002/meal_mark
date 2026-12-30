import 'dart:developer';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/features/auth/domain/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository({
    required this._auth,
    required this._google,
    required this._webClientId,
  });

  final GoTrueClient _auth;
  final GoogleSignIn _google;
  final String _webClientId;

  /// Google requires exactly one initialization per app run.
  late final _googleReady = _google.initialize(serverClientId: _webClientId);

  @override
  Stream<bool> watchSignedIn() =>
      _auth.onAuthStateChange.map((state) => state.session != null).distinct();

  @override
  Future<void> signInWithGoogle() => _guard(() async {
    await _googleReady;
    final account = await _google.authenticate();
    final idToken = account.authentication.idToken;
    if (idToken == null) throw const AppException.unexpected();
    await _auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
    );
  });

  @override
  Future<void> signOut() => _guard(() async {
    await _auth.signOut();
    await _googleReady;
    await _google.signOut();
  });

  Future<void> _guard(Future<void> Function() action) async {
    try {
      await action();
    } on GoogleSignInException catch (error) {
      if (error.code == GoogleSignInExceptionCode.canceled) return;
      log('Google sign-in failed', name: 'auth', error: error);
      throw const AppException('Google sign-in failed. Please try again.');
    } on AuthRetryableFetchException {
      throw const AppException.network();
    } on AuthException catch (error) {
      log('Supabase auth failed', name: 'auth', error: error);
      throw const AppException.unexpected();
    }
  }
}
