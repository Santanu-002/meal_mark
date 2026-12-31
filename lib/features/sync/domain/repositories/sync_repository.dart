import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_frequency.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_status.dart';

/// Keeps an account the same on its devices and the server.
abstract interface class SyncRepository {
  /// Null if the user was never asked.
  Stream<SyncStatus?> watchStatus(String ownerId);

  /// The latest syncs, newest first.
  Stream<List<SyncRun>> watchRuns(String ownerId);

  /// Turns sync on or off. From the first time on, changes are kept in a queue.
  Future<Result<Unit>> saveSettings(
    String ownerId, {
    required bool isOn,
    SyncFrequency frequency = SyncFrequency.everyChange,
  });

  /// Gets what is new and sends what is waiting, unless it should not sync now
  /// or is doing so already. Stops when [cancelled] completes.
  Future<Result<Unit>> sync(
    String ownerId,
    SyncCause cause, {
    required DateTime askedAt,
    required int attempt,
    required Future<void> cancelled,
  });
}
