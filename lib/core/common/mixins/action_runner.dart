import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';

/// Shows the progress and errors of a notifier's actions as its state.
mixin ActionRunner on AsyncNotifier<void> {
  /// Nothing runs until the user does something.
  @override
  FutureOr<void> build() {}

  /// Returns whether [action] succeeded.
  Future<bool> run(Future<Result<Unit>> Function() action) async {
    state = const AsyncLoading();
    final result = await action();
    if (ref.mounted) {
      state = result.fold(
        (failure) => AsyncError(failure, StackTrace.current),
        (_) => const AsyncData(null),
      );
    }
    return result.isRight();
  }
}
