import 'dart:async';

import 'package:meal_mark/core/services/background/background_service.dart';

/// Android's jobs, in memory.
class FakeBackgroundService implements BackgroundService {
  final _requests = StreamController<void Function(bool isDone)>();

  /// After how long the job runs, or null if none is booked.
  Duration? booked;

  /// Runs the job while the app is in memory, and returns whether it is done.
  Future<bool> ask() {
    final answer = Completer<bool>();
    _requests.add(answer.complete);
    return answer.future;
  }

  @override
  Stream<void Function(bool isDone)> get requests => _requests.stream;

  @override
  Future<void> init(void Function() entry) async {}

  @override
  Future<void> book(Duration delay, {bool isRunning = false}) async =>
      booked = delay;

  @override
  Future<void> cancel() async => booked = null;
}
