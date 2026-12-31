import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart' show AppLifecycleListener;

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_frequency.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_status.dart';
import 'package:meal_mark/features/sync/domain/sync_rules.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_di_providers.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_status_provider.dart';

/// Syncs by itself while it is listened to. True while it does.
final syncWorkerProvider = NotifierProvider<SyncWorker, bool>(SyncWorker.new);

/// Nobody has to call it after a change, and nobody waits for it: a change is
/// saved together with its place in the queue, and the queue wakes the worker.
class SyncWorker extends Notifier<bool> {
  /// Several changes in a row become one sync.
  static const _changeDelay = Duration(seconds: 3);

  /// How often to look for changes from other phones.
  static const _pullInterval = Duration(minutes: 15);

  static const _signOutPatience = Duration(seconds: 8);

  /// Nothing is planned while the app is not on the screen.
  bool _isOpen = true;
  String? _ownerId;
  Future<void> _cancelled = Future.value();
  Timer? _timer;
  DateTime? _nextAt;
  Future<Result<Unit>>? _running;

  /// When it was first woken since the last sync.
  DateTime? _askedAt;
  int _failures = 0;

  /// Starts again for each account, with whatever is still in the queue.
  @override
  bool build() {
    final session = ref.watch(sessionProvider);
    final cancelled = Completer<void>();
    _cancelled = cancelled.future;
    _ownerId = session is SignedIn ? session.userId : null;
    _running = null;
    _failures = 0;
    ref
      ..onDispose(cancelled.complete)
      ..onDispose(_stop);
    if (_ownerId == null) return false;

    final lifecycle = AppLifecycleListener(
      onShow: _return,
      onHide: _sendBeforeLeaving,
    );
    ref
      ..onDispose(lifecycle.dispose)
      ..listen(syncStatusProvider, _onStatus, fireImmediately: true);
    return false;
  }

  void _onStatus(
    AsyncValue<SyncStatus?>? previous,
    AsyncValue<SyncStatus?> next,
  ) {
    final status = next.value;
    if (status == null || !status.isOn) return _stop();

    final before = previous?.value;
    if (before == null || !before.isOn) {
      _wake(SyncCause.opened);
    } else if (status.waiting > before.waiting) {
      _wake(SyncCause.change, _changeDelay);
    } else if (status.frequency != before.frequency) {
      _wake(SyncCause.timer);
    }
  }

  /// After that, the phone's job takes over.
  void _sendBeforeLeaving() {
    _stop();
    if (ref.read(syncStatusProvider).value?.hasUnsent ?? false) {
      _wake(SyncCause.change);
    }
    _isOpen = false;
  }

  void _return() {
    _isOpen = true;
    _wake(SyncCause.opened);
  }

  /// Syncs after [delay], or earlier if that is planned already.
  void _wake(SyncCause cause, [Duration delay = Duration.zero]) {
    final now = DateTime.now();
    final at = now.add(delay);
    if (!_isOpen || (_nextAt?.isBefore(at) ?? false)) return;

    _stop();
    _nextAt = at;
    if (cause != SyncCause.timer) _askedAt ??= now;
    _timer = Timer(delay, () => unawaited(_run(cause)));
  }

  void _stop() {
    _timer?.cancel();
    _timer = _nextAt = null;
  }

  /// Syncs because the user asked for it.
  Future<Result<Unit>> syncNow() => _run(SyncCause.byHand);

  /// Sends what is waiting before the user signs out. They do not wait long:
  /// the rest stays in the queue until they sign in again.
  Future<void> sendWaiting() async {
    final status = ref.read(syncStatusProvider).value;
    if (!(status?.hasUnsent ?? false)) return;
    await _run(SyncCause.change)
        .timeout(_signOutPatience, onTimeout: () => right(unit));
  }

  /// Syncs because the phone asked for it, such as when there is internet again.
  /// False if it has to ask again later.
  Future<bool> syncForJob() async =>
      !(await _run(SyncCause.background)).isTemporaryFailure;

  /// Runs one sync at a time, and plans the next.
  Future<Result<Unit>> _run(SyncCause cause) async {
    _stop();
    while (_running != null) {
      await _running;
    }
    final ownerId = _ownerId;
    if (ownerId == null || !ref.mounted) return right(unit);

    final askedAt = _askedAt ?? DateTime.now();
    _askedAt = null;
    state = true;
    final running = ref
        .read(syncRepositoryProvider)
        .sync(
          ownerId,
          cause,
          askedAt: askedAt,
          attempt: _failures + 1,
          cancelled: _cancelled,
        );
    _running = running;
    final result = await running;
    // The user may have signed out meanwhile, which starts everything again.
    if (!ref.mounted || _running != running) return result;

    _running = null;
    state = false;
    result.match(
      (_) {
        _failures++;
        if (result.isTemporaryFailure) {
          _wake(SyncCause.timer, retryDelay(_failures));
        }
      },
      (_) {
        _failures = 0;
        _planNext();
      },
    );
    return result;
  }

  void _planNext() {
    final status = ref.read(syncStatusProvider).value;
    final due = status == null ? null : nextSyncAt(status);
    if (due == null) return;

    final wait = status!.frequency == SyncFrequency.everyChange
        ? _pullInterval
        : due.difference(DateTime.now());
    _wake(SyncCause.timer, wait.isNegative ? _pullInterval : wait);
  }
}
