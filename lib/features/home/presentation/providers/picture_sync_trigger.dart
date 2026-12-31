import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/meals/domain/entities/meals_to_keep.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_frequency.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_status.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

/// Syncs the picture together with the meals, and so only if the user turned
/// sync on, and as often as they chose.
final pictureSyncTriggerProvider = Provider<void>((ref) {
  void sync() => unawaited(ref.read(pictureSyncProvider.notifier).sync());

  ref
    ..listen(pictureSyncProvider, (_, _) {})
    // Has it ready before the settings open.
    ..listen(pictureProvider, (_, _) {})
    ..listen(mealsToKeepProvider, (_, keep) {
      if (keep == null) return;
      final pictures = ref.read(pictureSyncProvider.notifier);
      unawaited(pictures.resolve(replaces: keep == MealsToKeep.device));
    })
    ..listen(_lastSyncProvider, (_, lastSync) {
      if (lastSync != null) sync();
    })
    ..listen(_mustSendProvider, (_, mustSend) {
      if (mustSend) sync();
    }, fireImmediately: true);
});

/// When the meals were last synced. Null while sync is off.
final _lastSyncProvider = Provider<DateTime?>(
  (ref) => switch (ref.watch(syncStatusProvider).value) {
    SyncStatus(isOn: true, :final syncedAt) => syncedAt,
    _ => null,
  },
);

/// Whether a new picture is to be sent right away.
final _mustSendProvider = Provider<bool>(
  (ref) =>
      (ref.watch(hasUnsentPictureProvider).value ?? false) &&
      switch (ref.watch(syncStatusProvider).value) {
        SyncStatus(isOn: true, frequency: SyncFrequency.everyChange) => true,
        _ => false,
      },
);
