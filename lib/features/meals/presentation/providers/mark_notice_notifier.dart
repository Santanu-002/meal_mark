import 'dart:async';

import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/meals/domain/mark_notices.dart';
import 'package:meal_mark/features/meals/presentation/providers/marks_provider.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/today_provider.dart';

/// What to tell the user in the coming days. Null while it loads.
final markNoticesProvider = Provider.autoDispose<List<MarkNotice>?>((ref) {
  final dates = noticeDatesFrom(ref.watch(todayProvider));
  final plan = ref.watch(mealPlanProvider(dates)).value;
  return plan == null ? null : findMarkNotices(plan);
});

/// Keeps the phone's schedule the same as [markNoticesProvider] while it is
/// listened to.
final markNoticeProvider = NotifierProvider<MarkNoticeNotifier, void>(
  MarkNoticeNotifier.new,
);

class MarkNoticeNotifier extends Notifier<void> {
  List<MarkNotice>? _scheduled;
  List<MarkNotice>? _next;
  var _isRunning = false;

  @override
  void build() => ref.listen(markNoticesProvider, (_, notices) {
    _next = notices;
    unawaited(_schedule());
  }, fireImmediately: true);

  /// One at a time, so that an older schedule never replaces a newer one. If it
  /// fails, the next change tries again.
  Future<void> _schedule() async {
    if (_isRunning) return;

    _isRunning = true;
    for (var next = _next; next != null; next = _next) {
      _next = null;
      if (_scheduled?.contentEquals(next) ?? false) continue;

      final result = await ref
          .read(markNoticeRepositoryProvider)
          .replaceNotices(next);
      _scheduled = result.isRight() ? next : null;
      if (!ref.mounted) return;
    }
    _isRunning = false;
  }
}

/// The date of the notice that the user opened last.
final openedNoticeProvider =
    StreamNotifierProvider<OpenedNoticeNotifier, DateTime>(
      OpenedNoticeNotifier.new,
    );

class OpenedNoticeNotifier extends StreamNotifier<DateTime> {
  @override
  Stream<DateTime> build() =>
      ref.watch(markNoticeRepositoryProvider).watchOpenedDates();

  /// Two notices can be about the same date.
  @override
  bool updateShouldNotify(
    AsyncValue<DateTime> previous,
    AsyncValue<DateTime> next,
  ) => true;
}
