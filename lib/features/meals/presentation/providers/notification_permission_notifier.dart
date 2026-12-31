import 'dart:async';

import 'package:dartx/dartx.dart';
import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/meals/domain/repositories/mark_notice_repository.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_provider.dart';

/// Whether the phone lets the app show notifications. The user can change that
/// in its settings, so it checks again on returning to the app.
final notificationPermissionProvider =
    AsyncNotifierProvider.autoDispose<NotificationPermissionNotifier, bool>(
      NotificationPermissionNotifier.new,
    );

/// Whether the user's meals would notify them, but the phone does not let them.
final missesNotificationsProvider = Provider.autoDispose<bool>((ref) {
  final wantsThem = ref
      .watch(activeMealsProvider)
      .any((meal) => meal.isAutomatic && meal.notifiesWhenMarked);
  return wantsThem &&
      !(ref.watch(notificationPermissionProvider).value ?? true);
});

/// Whether meals are marked automatically, and the user hears of none.
final offersNotificationsProvider = Provider.autoDispose<bool>((ref) {
  final automatic = ref
      .watch(activeMealsProvider)
      .where((meal) => meal.isAutomatic);
  return ref.watch(missesNotificationsProvider) ||
      automatic.isNotEmpty && automatic.none((meal) => meal.notifiesWhenMarked);
});

class NotificationPermissionNotifier extends AsyncNotifier<bool> {
  MarkNoticeRepository get _repository =>
      ref.read(markNoticeRepositoryProvider);

  @override
  Future<bool> build() {
    final lifecycle = AppLifecycleListener(onResume: ref.invalidateSelf);
    ref.onDispose(lifecycle.dispose);
    return _isAllowed();
  }

  /// Asks for permission. Returns whether the app has it now.
  Future<bool> request() async {
    final result = await _repository.requestPermission();
    return _finish(result.getOrElse((_) => false));
  }

  /// Opens the phone's settings, and waits until the user is back. Returns
  /// whether the app has permission now.
  Future<bool> requestInSettings() async {
    final isBack = Completer<void>();
    final lifecycle = AppLifecycleListener(
      onResume: () {
        if (!isBack.isCompleted) isBack.complete();
      },
    );
    final hasOpened = (await _repository.openSettings()).getOrElse(
      (_) => false,
    );
    if (hasOpened) await isBack.future;
    lifecycle.dispose();
    return hasOpened && ref.mounted && _finish(await _isAllowed());
  }

  bool _finish(bool isAllowed) {
    if (ref.mounted) state = AsyncData(isAllowed);
    return isAllowed;
  }

  Future<bool> _isAllowed() async =>
      (await _repository.isAllowed()).getOrElse((_) => false);
}
