import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart' show AppLifecycleListener;

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/auto_marker.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/presentation/providers/holidays_provider.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_provider.dart';
import 'package:meal_mark/features/meals/presentation/providers/today_provider.dart';

/// Marks meals automatically while it is listened to. Its value is how many
/// meals of earlier days were marked last, to tell the user.
final autoMarkProvider = AsyncNotifierProvider<AutoMarkNotifier, int>(
  AutoMarkNotifier.new,
);

class AutoMarkNotifier extends AsyncNotifier<int> {
  Timer? _timer;

  /// Runs on opening the app and returning to it, when a meal is due, at
  /// midnight, and after a change to the meals or days off.
  @override
  FutureOr<int> build() {
    void run() => unawaited(catchUp());

    final lifecycle = AppLifecycleListener(onShow: run);
    ref
      ..watch(ownerIdProvider)
      ..listen(mealsProvider, (_, _) => run(), fireImmediately: true)
      ..listen(holidayRulesProvider, (_, _) => run())
      ..listen(todayProvider, (_, _) => run())
      ..onDispose(lifecycle.dispose)
      ..onDispose(() => _timer?.cancel());
    return 0;
  }

  Future<Result<Unit>> catchUp({bool isPlanChanging = false}) async {
    final ownerId = ref.read(ownerIdProvider);
    // Until then, a guest's meals may still move to the account.
    if (ownerId == null || !ref.read(mealsProvider).hasValue) {
      return right(unit);
    }

    final now = DateTime.now();
    final result = await ref
        .read(markRepositoryProvider)
        .catchUp(ownerId, now, isPlanChanging: isPlanChanging);
    // The user may have signed out or in meanwhile.
    if (ref.mounted && ref.read(ownerIdProvider) == ownerId) {
      result.match(
        (failure) => state = AsyncError(failure, StackTrace.current),
        (result) => _finish(result, now),
      );
    }
    return result.map((_) => unit);
  }

  void _finish(CatchUp result, DateTime now) {
    _timer?.cancel();
    if (result.nextDue case final nextDue?) {
      _timer = Timer(nextDue.difference(now), () => unawaited(catchUp()));
    }
    final earlier = result.marks.keys.where(
      (mark) =>
          mark.status == MarkStatus.eaten && mark.date.isBefore(now.dateOnly),
    );
    if (earlier.isNotEmpty) state = AsyncData(earlier.length);
  }

  @override
  bool updateShouldNotify(AsyncValue<int> previous, AsyncValue<int> next) =>
      true;
}
