import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart';

import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/services/notifications/app_notification.dart';

/// Schedules notifications, which the phone shows even if the app is closed.
/// They can be some minutes late: exact times need a special permission.
class NotificationService {
  NotificationService(this._plugin);

  /// In `android/app/src/main/res/drawable/`.
  static const _icon = 'ic_notification';

  /// With another one, the user's choices for it in the phone's settings are
  /// lost.
  static const _channelId = 'updates';

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      _channelId,
      AppStrings.notificationChannel,
    ),
  );

  final FlutterLocalNotificationsPlugin _plugin;

  // Keeps what was opened until someone listens.
  final _opened = StreamController<String>();

  /// The payloads of the notifications that the user opens, starting with the
  /// one that opened the app.
  Stream<String> get opened => _opened.stream;

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation();

  /// Call it once, at startup.
  Future<void> init() async {
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings(_icon),
      ),
      onDidReceiveNotificationResponse: _open,
    );
    final launch = await _plugin.getNotificationAppLaunchDetails();
    if (launch case NotificationAppLaunchDetails(
      didNotificationLaunchApp: true,
      :final notificationResponse?,
    )) {
      _open(notificationResponse);
    }
  }

  void _open(NotificationResponse response) {
    if (response.payload case final payload?) _opened.add(payload);
  }

  Future<bool> isAllowed() async =>
      await _android?.areNotificationsEnabled() ?? false;

  /// Asks the user, unless the phone no longer lets the app ask. Returns
  /// whether notifications are allowed.
  Future<bool> requestPermission() async =>
      await _android?.requestNotificationsPermission() ?? false;

  /// Opens this app's notifications in the phone's settings. Returns whether
  /// that worked.
  Future<bool> openSettings() async =>
      await _plugin.openAppNotificationSettings() ?? false;

  /// The IDs of those that are still to be shown.
  Future<Set<int>> scheduledIds() async => {
    for (final request in await _plugin.pendingNotificationRequests())
      request.id,
  };

  Future<void> schedule(AppNotification notification) => _plugin.zonedSchedule(
    id: notification.id,
    title: notification.title,
    body: notification.body,
    payload: notification.payload,
    scheduledDate: TZDateTime.from(notification.at, UTC),
    notificationDetails: _details,
    androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
  );

  Future<void> cancel(int id) => _plugin.cancel(id: id);
}
