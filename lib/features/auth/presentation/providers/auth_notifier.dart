import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/common/mixins/action_runner.dart';
import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/domain/repositories/auth_repository.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_di_providers.dart';
import 'package:meal_mark/features/auth/presentation/providers/session_notifier.dart';

/// Which control started a sign-in or sign-out, so only that one spins and
/// reports its error.
enum AuthSource {
  googleButton,
  accountTile,
  signInSheet,
  signOutButton,
  survey,
  syncBanner,
}

final authProvider = AsyncNotifierProvider<AuthNotifier, void>(
  AuthNotifier.new,
);

/// The state of [authProvider] for one control.
final authStateForProvider = Provider.family<AsyncValue<void>, AuthSource>((
  ref,
  source,
) {
  final active = ref.watch(_authSourceProvider);
  final state = ref.watch(authProvider);
  return active == source ? state : const AsyncData(null);
});

final _authSourceProvider = NotifierProvider<_AuthSourceNotifier, AuthSource?>(
  _AuthSourceNotifier.new,
);

class _AuthSourceNotifier extends Notifier<AuthSource?> {
  @override
  AuthSource? build() => null;

  void set(AuthSource? source) => state = source;
}

/// Runs sign-in and sign-out, exposing their loading and error states.
class AuthNotifier extends AsyncNotifier<void> with ActionRunner {
  AuthRepository get _repository => ref.read(authRepositoryProvider);

  @override
  FutureOr<void> build() {}

  Future<void> signIn({AuthSource? from}) => _runFrom(
    from,
    () async => (await _repository.signInWithGoogle()).orThrow,
  );

  /// Stays signed in if [before] fails.
  Future<void> signOut({Future<void> Function()? before, AuthSource? from}) =>
      _runFrom(from, () async {
        await before?.call();
        (await _repository.signOut()).orThrow;
      });

  /// Signs out of the current account and immediately opens Google's account
  /// picker so the user can choose another one without leaving the screen.
  Future<void> switchAccount({AuthSource? from}) => _runFrom(from, () async {
    // Signing out works without internet too, but not what follows.
    (await _repository.checkConnection()).orThrow;
    (await _repository.signOut()).orThrow;
    (await _repository.signInWithGoogle()).orThrow;
  });

  /// Returns to the welcome page, such as to choose another account after all.
  Future<void> startOver({AuthSource? from}) => _runFrom(from, () async {
    if (ref.read(sessionProvider) is SignedIn) {
      (await _repository.signOut()).orThrow;
    }
    await ref.read(sessionProvider.notifier).leaveGuest();
  });

  /// Shows anything that [action] throws as an error.
  Future<void> _runFrom(AuthSource? from, Future<void> Function() action) {
    if (state.isLoading) return Future.value();
    // Clear the previous source before clearing any old error, so the new
    // control never flashes an error from the previous one.
    ref.read(_authSourceProvider.notifier).set(null);
    state = const AsyncData(null);
    ref.read(_authSourceProvider.notifier).set(from);
    return run(() => runCatchingUnit(action));
  }
}
