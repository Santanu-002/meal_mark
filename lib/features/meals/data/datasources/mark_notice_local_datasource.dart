import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/services/notifications/app_notification.dart';
import 'package:meal_mark/core/services/notifications/notification_service.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/domain/mark_notices.dart';

/// Turns notices into notifications of this device.
class MarkNoticeLocalDataSource {
  const MarkNoticeLocalDataSource(this._notifications);

  final NotificationService _notifications;

  Future<bool> isAllowed() => _notifications.isAllowed();

  Future<bool> requestPermission() => _notifications.requestPermission();

  Future<bool> openSettings() => _notifications.openSettings();

  Stream<DateTime> watchOpenedDates() =>
      _notifications.opened.map(parseIsoDate);

  /// One whose time has just passed stays, as the phone may show it late.
  Future<void> replaceNotices(List<MarkNotice> notices) async {
    final notifications = notices.map(_toNotification).toList();
    final ids = {for (final notification in notifications) notification.id};
    for (final id in await _notifications.scheduledIds()) {
      if (!ids.contains(id)) await _notifications.cancel(id);
    }
    // All of them, because the phone forgets them when it stops the app.
    for (final notification in notifications) {
      if (notification.at.isAfter(DateTime.now())) {
        await _notifications.schedule(notification);
      }
    }
  }

  static AppNotification _toNotification(MarkNotice notice) => switch (notice) {
    MealsMarkedNotice(:final at, :final date, :final meals) => (
      id: _idOf(at, isNextDay: at.dateOnly != date),
      title: MarkingStrings.markedAsEaten(meals),
      body: MarkingStrings.changeMark,
      at: at,
      payload: date.isoDate,
    ),
    OpenAppNotice(:final at) => (
      id: _idOf(at),
      title: MarkingStrings.openApp,
      body: MarkingStrings.openAppReason,
      at: at,
      payload: null,
    ),
  };

  /// The same for the same notice, so that it never shows twice. Meals of two
  /// days can be due at once, if one is marked after midnight.
  static int _idOf(DateTime at, {bool isNextDay = false}) =>
      at.millisecondsSinceEpoch ~/ Duration.millisecondsPerMinute * 2 +
      (isNextDay ? 1 : 0);
}
