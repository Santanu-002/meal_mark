import 'package:meal_mark/core/services/background/background_service.dart';

/// Books the sync that the phone runs when the app is closed.
class SyncJobLocalDataSource {
  const SyncJobLocalDataSource(this._background);

  /// The app itself is faster if it stays open.
  static const _shortestDelay = Duration(minutes: 1);

  final BackgroundService _background;

  Stream<void Function(bool isDone)> get requests => _background.requests;

  Future<void> book(DateTime at, {required bool isRunning}) {
    final delay = at.difference(DateTime.now());
    return _background.book(
      delay < _shortestDelay ? _shortestDelay : delay,
      isRunning: isRunning,
    );
  }

  Future<void> cancel() => _background.cancel();
}
