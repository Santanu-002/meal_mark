import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart' show unit;

import 'package:meal_mark/core/common/mixins/action_runner.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_frequency.dart';
import 'package:meal_mark/features/sync/domain/repositories/sync_repository.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_di_providers.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_worker.dart';

final syncSettingsProvider = AsyncNotifierProvider<SyncSettingsNotifier, void>(
  SyncSettingsNotifier.new,
);

/// Changes how the account syncs, and syncs when the user asks.
class SyncSettingsNotifier extends AsyncNotifier<void> with ActionRunner {
  late Future<void> _cancelled;

  SyncRepository get _repository => ref.read(syncRepositoryProvider);

  String get _ownerId => ref.read(ownerIdProvider)!;

  @override
  FutureOr<void> build() {
    ref.watch(ownerIdProvider);
    final cancelled = Completer<void>();
    ref.onDispose(cancelled.complete);
    _cancelled = cancelled.future;
  }

  /// Returns whether the user first has to choose which meals to [keep].
  Future<bool> turnOn({MealsToKeep? keep}) async {
    var isOn = true;
    await run(() async {
      final result = await _repository.turnOn(
        _ownerId,
        cancelled: _cancelled,
        keep: keep,
      );
      return result.map((value) {
        isOn = value;
        return unit;
      });
    });
    return !isOn;
  }

  /// Saves the answer of the survey. The account was looked for before it, and
  /// had no meals.
  Future<void> saveAnswer({required bool syncs}) =>
      run(() => _repository.saveSettings(_ownerId, isOn: syncs));

  Future<void> turnOff(SyncFrequency frequency) => run(
    () => _repository.saveSettings(_ownerId, isOn: false, frequency: frequency),
  );

  Future<void> setFrequency(SyncFrequency frequency) => run(
    () => _repository.saveSettings(_ownerId, isOn: true, frequency: frequency),
  );

  Future<void> syncNow() => run(ref.read(syncWorkerProvider.notifier).syncNow);
}
