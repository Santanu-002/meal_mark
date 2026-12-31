import 'dart:async';
import 'dart:isolate';
import 'dart:ui';

import 'package:workmanager/workmanager.dart';

/// Lets Android run a job once there is internet, even if the app was closed.
///
/// Android starts the job apart from the app, with nothing in memory. So that
/// both never work at once, the job first asks the app to do it, and only works
/// itself if nobody answers.
class BackgroundService {
  BackgroundService(this._workmanager);

  static const _job = 'job';

  /// Where the job finds an app that is still in memory.
  static const _appPort = 'com.mealmark.app.job';

  /// An app that is in memory answers at once.
  static const _answerTime = Duration(seconds: 5);

  /// Android stops a job after ten minutes.
  static const _workTime = Duration(minutes: 9);

  final Workmanager _workmanager;
  final _requests = StreamController<void Function(bool isDone)>();

  /// The app has to do the job, and then say whether it is done.
  Stream<void Function(bool isDone)> get requests => _requests.stream;

  /// Call it once, at startup. Android runs [entry] for a job, which has to be a
  /// top-level function that calls [run].
  Future<void> init(void Function() entry) async {
    final port = ReceivePort()..listen(_onRequest);
    // The one of an app that was closed may still be there.
    IsolateNameServer.removePortNameMapping(_appPort);
    IsolateNameServer.registerPortWithName(port.sendPort, _appPort);
    await _workmanager.initialize(entry);
  }

  void _onRequest(Object? message) {
    final job = message! as SendPort;
    job.send(null);
    _requests.add(job.send);
  }

  /// Books the job for after [delay], instead of the one that is booked. The job
  /// itself has to say that it [isRunning], or booking the next would stop it.
  Future<void> book(Duration delay, {bool isRunning = false}) =>
      _workmanager.registerOneOffTask(
        _job,
        _job,
        initialDelay: delay,
        constraints: Constraints(networkType: NetworkType.connected),
        existingWorkPolicy: isRunning
            ? ExistingWorkPolicy.append
            : ExistingWorkPolicy.replace,
      );

  Future<void> cancel() => _workmanager.cancelByUniqueName(_job);

  /// Does the job. [work] says whether it is done. Otherwise Android tries again
  /// later, waiting longer each time.
  static void run(Future<bool> Function() work) =>
      Workmanager().executeTask((_, _) async => await askApp() ?? await work());

  /// Lets the app do the job, and returns whether it is done. Null if the app is
  /// not in memory.
  static Future<bool?> askApp({Duration answerTime = _answerTime}) async {
    final app = IsolateNameServer.lookupPortByName(_appPort);
    if (app == null) return null;

    final port = ReceivePort();
    final answers = StreamIterator(port);
    try {
      app.send(port.sendPort);
      await answers.moveNext().timeout(answerTime);
    } on TimeoutException {
      return null;
    }
    try {
      await answers.moveNext().timeout(_workTime);
      return answers.current as bool;
    } on TimeoutException {
      return false;
    } finally {
      port.close();
    }
  }
}
