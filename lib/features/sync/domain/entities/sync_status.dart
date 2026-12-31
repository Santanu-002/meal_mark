import 'package:equatable/equatable.dart';

import 'package:meal_mark/features/sync/domain/entities/sync_frequency.dart';

/// How an account syncs on this device, and what is still to be sent.
class SyncStatus extends Equatable {
  const SyncStatus({
    required this.isOn,
    this.frequency = SyncFrequency.everyChange,
    this.syncedAt,
    this.waiting = 0,
    this.refused = 0,
  });

  final bool isOn;
  final SyncFrequency frequency;

  /// When it last had everything, if ever.
  final DateTime? syncedAt;

  /// How many changes are in the queue.
  final int waiting;

  /// How many of those the server did not take.
  final int refused;

  /// Whether a sync has something to send.
  bool get hasUnsent => waiting > refused;

  @override
  List<Object?> get props => [isOn, frequency, syncedAt, waiting, refused];
}
