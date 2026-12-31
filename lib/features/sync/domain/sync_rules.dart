import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_frequency.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_status.dart';

/// Whether to sync now. The app and the background job both ask it before every
/// sync, with the [status] as it is saved at that moment.
bool shouldSync(SyncStatus? status, SyncCause cause, DateTime now) {
  if (status == null || !status.isOn) return false;
  if (cause == SyncCause.byHand) return true;
  return switch (nextSyncAt(status)) {
    null => false,
    final next => !next.isAfter(now),
  };
}

/// When the next sync is due. In the past if any time is fine, and null if only
/// the user may start one.
DateTime? nextSyncAt(SyncStatus status) {
  final SyncStatus(:frequency, :syncedAt) = status;
  if (!status.isOn || frequency == SyncFrequency.manual) return null;
  return syncedAt?.add(frequency.interval ?? Duration.zero) ??
      DateTime.fromMillisecondsSinceEpoch(0);
}

/// When the phone should sync if the app is closed by then, or null if there is
/// no need to.
DateTime? nextJobAt(SyncStatus? status) {
  if (status == null) return null;
  final isUpToDate =
      status.frequency == SyncFrequency.everyChange && !status.hasUnsent;
  return isUpToDate ? null : nextSyncAt(status);
}

extension SyncResult on Result<Object> {
  /// Whether to try the same again after a while.
  bool get isTemporaryFailure => fold(isTemporary, (_) => false);
}

/// Whether [failure] may be gone by itself after a while.
bool isTemporary(AppFailure failure) =>
    failure is NetworkFailure || failure is ServerFailure;

/// How long to wait after failing for the [attempt]th time: 30 seconds, then
/// twice as long each time, up to 15 minutes.
Duration retryDelay(int attempt) {
  const first = Duration(seconds: 30);
  const longest = Duration(minutes: 15);
  // Twice as long as after this one would be more than the longest.
  const lastDoubled = 5;
  return attempt > lastDoubled ? longest : first * (1 << (attempt - 1));
}
