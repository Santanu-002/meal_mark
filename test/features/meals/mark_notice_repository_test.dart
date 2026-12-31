import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/services/notifications/app_notification.dart';
import 'package:meal_mark/core/services/notifications/notification_service.dart';
import 'package:meal_mark/features/meals/data/datasources/mark_notice_local_datasource.dart';
import 'package:meal_mark/features/meals/data/repositories/mark_notice_repository_impl.dart';
import 'package:meal_mark/features/meals/domain/mark_notices.dart';

class MockNotificationService extends Mock implements NotificationService {}

void main() {
  late MockNotificationService service;
  late MarkNoticeRepositoryImpl repository;
  final now = DateTime.now();

  MealsMarkedNotice noticeIn(
    Duration time, {
    List<String> meals = const ['Lunch'],
    int daysBefore = 0,
  }) {
    final at = now.add(time);
    return MealsMarkedNotice(
      at,
      date: at.dateOnly.plusDays(-daysBefore),
      meals: meals,
    );
  }

  setUpAll(
    () => registerFallbackValue((
      id: 0,
      title: '',
      body: '',
      at: now,
      payload: null,
    )),
  );

  setUp(() {
    service = MockNotificationService();
    repository = MarkNoticeRepositoryImpl(MarkNoticeLocalDataSource(service));
    when(() => service.scheduledIds()).thenAnswer((_) async => {});
    when(() => service.schedule(any())).thenAnswer((_) async {});
    when(() => service.cancel(any())).thenAnswer((_) async {});
  });

  Future<List<AppNotification>> scheduled(List<MarkNotice> notices) async {
    final result = await repository.replaceNotices(notices);
    expect(result.isRight(), isTrue);
    return verify(() => service.schedule(captureAny())).captured
        .cast<AppNotification>();
  }

  test('says which meals were marked, and opens their day', () async {
    final notice = noticeIn(
      const Duration(hours: 1),
      meals: ['Breakfast', 'Fruit', 'Lunch'],
    );
    final notification = (await scheduled([notice])).single;

    expect(notification.title, 'Breakfast, Fruit and Lunch marked as eaten');
    expect(notification.at, notice.at);

    when(() => service.opened)
        .thenAnswer((_) => Stream.value(notification.payload!));
    expect(await repository.watchOpenedDates().first, notice.date);
  });

  test('cancels what no longer applies, and keeps what is late', () async {
    final late = noticeIn(const Duration(minutes: -1));
    final next = noticeIn(const Duration(hours: 1));
    final [first, second] = await scheduled([
      noticeIn(const Duration(hours: 1)),
      noticeIn(const Duration(hours: 2)),
    ]);
    final lateId = first.id - 61 * 2;
    when(() => service.scheduledIds())
        .thenAnswer((_) async => {lateId, first.id, second.id});

    expect((await scheduled([late, next])).single.id, first.id);
    verify(() => service.cancel(second.id)).called(1);
    verifyNever(() => service.cancel(lateId));
  });

  test('keeps meals of two days apart, even at the same time', () async {
    const time = Duration(hours: 1);
    final ids = {
      for (final notification in await scheduled([
        noticeIn(time),
        noticeIn(time, daysBefore: 1),
      ]))
        notification.id,
    };

    expect(ids, hasLength(2));
    // What Android can hold.
    expect(ids.every((id) => id < 1 << 31), isTrue);
  });

  test('returns a failure of the phone', () async {
    when(() => service.scheduledIds()).thenThrow(Exception());
    when(() => service.requestPermission()).thenThrow(Exception());

    expect((await repository.replaceNotices(const [])).isLeft(), isTrue);
    expect((await repository.requestPermission()).isLeft(), isTrue);
  });
}
