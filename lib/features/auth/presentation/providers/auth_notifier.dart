import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/common/mixins/action_runner.dart';
import 'package:meal_mark/features/auth/domain/repositories/auth_repository.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_di_providers.dart';

final authProvider = AsyncNotifierProvider<AuthNotifier, void>(
  AuthNotifier.new,
);

/// Runs sign-in and sign-out, exposing their loading and error states.
class AuthNotifier extends AsyncNotifier<void> with ActionRunner {
  AuthRepository get _repository => ref.read(authRepositoryProvider);

  @override
  FutureOr<void> build() {}

  Future<void> signIn() => run(_repository.signInWithGoogle);

  Future<void> signOut({Future<void> Function()? before}) => run(() async {
    await before?.call();
    return _repository.signOut();
  });
}
