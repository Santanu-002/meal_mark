import 'dart:developer';

import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/error/app_failure.dart';

/// What every repository call that can fail returns.
typedef Result<T> = Either<AppFailure, T>;

extension ResultExtensions<T> on Result<T> {
  /// For a repository that uses another one, inside [runCatching].
  T get orThrow => getOrElse((failure) => throw failure);
}

/// Runs a repository's [action], returning anything it throws as a failure.
Future<Result<T>> runCatching<T>(Future<T> Function() action) =>
    TaskEither.tryCatch(action, (error, stackTrace) {
      if (error is! NetworkException) {
        log('Request failed', error: error, stackTrace: stackTrace);
      }
      return AppFailure.fromException(error);
    }).run();

/// [runCatching] for an [action] that returns nothing.
Future<Result<Unit>> runCatchingUnit(Future<void> Function() action) =>
    runCatching(() => action().then((_) => unit));
