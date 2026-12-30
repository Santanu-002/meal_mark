import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:meal_mark/core/config/env.dart';
import 'package:meal_mark/core/di/providers.dart';
import 'package:meal_mark/features/auth/data/supabase_auth_repository.dart';
import 'package:meal_mark/features/auth/domain/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => SupabaseAuthRepository(
    auth: ref.watch(supabaseAuthProvider),
    google: GoogleSignIn.instance,
    webClientId: Env.googleWebClientId,
  ),
);

final signedInProvider = StreamProvider<bool>(
  (ref) => ref.watch(authRepositoryProvider).watchSignedIn(),
);

final authControllerProvider = AsyncNotifierProvider<AuthController, void>(
  AuthController.new,
);

/// Runs sign-in and sign-out, exposing their loading and error states.
class AuthController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> signIn() =>
      _run(ref.read(authRepositoryProvider).signInWithGoogle);

  Future<void> signOut() => _run(ref.read(authRepositoryProvider).signOut);

  Future<void> _run(Future<void> Function() action) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(action);
  }
}
