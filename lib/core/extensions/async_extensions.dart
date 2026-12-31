import 'package:flutter_riverpod/flutter_riverpod.dart';

extension FirstLoad on AsyncValue<Object?> {
  /// Whether nothing is known yet, not even an earlier value or an error.
  bool get isFirstLoad => isLoading && !hasValue;
}

extension AllLoaded on Iterable<AsyncValue<Object?>> {
  /// The result of [build] once all of them have a value. Until then, the
  /// first that is still loading or has failed.
  AsyncValue<T> whenAllLoaded<T>(T Function() build) {
    for (final value in this) {
      if (!value.hasValue) {
        return value.whenData((_) => throw StateError('There is no value'));
      }
    }
    return AsyncData(build());
  }
}
