import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/common/mixins/action_runner.dart';
import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/meals/presentation/providers/auto_mark_notifier.dart';

/// For notifiers that change the meals or days off.
mixin PlanChanger on ActionRunner {
  /// Runs [action] after marking what is due by the old plan, and only if that
  /// succeeds.
  Future<bool> changePlan(Future<Result<Unit>> Function() action) =>
      run(() async {
        final caughtUp = await ref
            .read(autoMarkProvider.notifier)
            .catchUp(isPlanChanging: true);
        return caughtUp.isLeft() ? caughtUp : action();
      });
}
