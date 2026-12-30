import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/auth/domain/repositories/auth_repository.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_di_providers.dart';

final authProvider = AsyncNotifierProvider<AuthNotifier, void>(
  AuthNotifier.new,
);

/// Runs sign-in and sign-out, exposing their loading and error states.
class AuthNotifier extends AsyncNotifier<void> {
  AuthRepository get _repository => ref.read(authRepositoryProvider);

  @override
  FutureOr<void> build() {}

  Future<void> signIn() => _run(_repository.signInWithGoogle);

  Future<void> signOut() => _run(_repository.signOut);

  Future<void> _run(Future<Result<Unit>> Function() action) async {
    state = const AsyncLoading();
    final result = await action();
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (_) => const AsyncData(null),
    );
  }
}
