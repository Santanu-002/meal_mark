import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_frequency.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_status.dart';
import 'package:meal_mark/features/sync/domain/sync_rules.dart';

void main() {
  final now = DateTime(2027, 1, 12, 12);

  bool syncs(
    SyncFrequency frequency,
    SyncCause cause, {
    Duration? ago,
    bool isOn = true,
  }) => shouldSync(
    SyncStatus(
      isOn: isOn,
      frequency: frequency,
      syncedAt: ago == null ? null : now.subtract(ago),
    ),
    cause,
    now,
  );

  test('nothing syncs before the user agrees, or once it is off', () {
    for (final cause in SyncCause.values) {
      expect(shouldSync(null, cause, now), isFalse);
      expect(syncs(SyncFrequency.everyChange, cause, isOn: false), isFalse);
    }
  });

  test('the user may always sync', () {
    for (final frequency in SyncFrequency.values) {
      expect(syncs(frequency, SyncCause.byHand, ago: Duration.zero), isTrue);
    }
  });

  test('syncs by itself only as often as chosen', () {
    const change = SyncCause.change;
    expect(syncs(SyncFrequency.everyChange, change, ago: Duration.zero), true);
    expect(syncs(SyncFrequency.manual, change), isFalse);
    expect(syncs(SyncFrequency.daily, change), isTrue);
    expect(
      syncs(SyncFrequency.daily, change, ago: const Duration(hours: 23)),
      isFalse,
    );
    expect(
      syncs(SyncFrequency.daily, change, ago: const Duration(hours: 24)),
      isTrue,
    );
    expect(
      syncs(SyncFrequency.weekly, change, ago: const Duration(days: 6)),
      isFalse,
    );
    expect(
      syncs(SyncFrequency.weekly, change, ago: const Duration(days: 7)),
      isTrue,
    );
  });

  test('waits longer after each failure, up to 15 minutes', () {
    expect(
      [for (var i = 1; i <= 7; i++) retryDelay(i).inSeconds],
      [30, 60, 120, 240, 480, 900, 900],
    );
  });

  test('tries again only when that can help', () {
    expect(isTemporary(const NetworkFailure()), isTrue);
    expect(isTemporary(const ServerFailure('')), isTrue);
    expect(isTemporary(const UpgradeRequiredFailure('')), isFalse);
    expect(isTemporary(const UnauthorizedFailure('')), isFalse);
  });
}
