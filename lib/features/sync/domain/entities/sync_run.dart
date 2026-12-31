import 'package:equatable/equatable.dart';

/// Why a sync starts.
enum SyncCause {
  /// Something was changed on this device.
  change,

  /// The app was opened, or returned to.
  opened,

  /// Enough time has passed, or the last try failed.
  timer,

  /// Android ran the job, such as once there was internet again.
  background,

  /// The user asked for it.
  byHand,
}

/// One sync in the log.
class SyncRun extends Equatable {
  const SyncRun({
    required this.id,
    required this.cause,
    required this.attempt,
    required this.createdAt,
    this.startedAt,
    this.finishedAt,
    this.sent = 0,
    this.received = 0,
    this.error,
    this.retryAt,
  });

  final int id;
  final SyncCause cause;

  /// From 1, and one more each time it is tried again.
  final int attempt;

  /// When it was asked for.
  final DateTime createdAt;
  final DateTime? startedAt;

  /// Null while it runs, or if the app was closed meanwhile.
  final DateTime? finishedAt;
  final int sent;
  final int received;
  final String? error;

  /// When it is tried again, if it failed.
  final DateTime? retryAt;

  @override
  List<Object?> get props => [
    id,
    cause,
    attempt,
    createdAt,
    startedAt,
    finishedAt,
    sent,
    received,
    error,
    retryAt,
  ];
}
