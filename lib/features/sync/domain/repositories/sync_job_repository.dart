import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';

/// Has the phone sync when the app is closed.
abstract interface class SyncJobRepository {
  /// Tells the app that the phone wants it to sync, such as because there is
  /// internet again. Call the function with whether it worked.
  Stream<void Function(bool isDone)> get requests;

  /// Books the only job for [at], or cancels it if null. It may run later, as it
  /// needs internet. [isRunning] is for a job that books the next one.
  Future<Result<Unit>> book(DateTime? at, {bool isRunning = false});
}
