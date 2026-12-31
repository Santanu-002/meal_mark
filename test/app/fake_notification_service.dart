import 'dart:async';

import 'package:meal_mark/core/services/notifications/app_notification.dart';
import 'package:meal_mark/core/services/notifications/notification_service.dart';

/// A phone's notifications, in memory.
class FakeNotificationService implements NotificationService {
  final scheduled = <int, AppNotification>{};
  final openedNow = StreamController<String>();

  var allowed = true;

  /// Whether the user agrees when asked.
  var agrees = true;
  var settingsOpened = 0;

  @override
  Stream<String> get opened => openedNow.stream;

  @override
  Future<void> init() async {}

  @override
  Future<bool> isAllowed() async => allowed;

  @override
  Future<bool> requestPermission() async => allowed = allowed || agrees;

  @override
  Future<bool> openSettings() async {
    settingsOpened++;
    return true;
  }

  @override
  Future<Set<int>> scheduledIds() async => scheduled.keys.toSet();

  @override
  Future<void> schedule(AppNotification notification) async =>
      scheduled[notification.id] = notification;

  @override
  Future<void> cancel(int id) async => scheduled.remove(id);
}
