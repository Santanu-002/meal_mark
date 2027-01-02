import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/meals/domain/entities/meals_to_keep.dart';
import 'package:meal_mark/features/sync/domain/entities/account_opening.dart';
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

  /// Brings back the account's meals on a device that has none, and turns sync
  /// on for them. Returns whether there were any, and tells how far it is, from
  /// 0 to 1. A guest's meals move to an account that has none anywhere, or that
  /// they came from. Nothing is asked of the server for the account that was
  /// used here last.
  Future<Result<bool>> openAccount(
    String ownerId, {
    required Future<void> cancelled,
    void Function(double progress)? onProgress,
    void Function(AccountOpeningStep step)? onStep,
  });

  /// Lets a guest without meals go on with those of the account that was used
  /// here last, if the server ended its session. Returns whether there were any.
  Future<Result<bool>> openGuest();

  /// Turns sync on for the first time. Returns false, without doing so, if both
  /// this device and the account have meals and [keep] does not say which to go
  /// on with. Everything on the other side is deleted.
  Future<Result<bool>> turnOn(
    String ownerId, {
    required Future<void> cancelled,
    MealsToKeep? keep,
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
