import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/sync/domain/entities/account_opening.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_di_providers.dart';

/// Gets an account ready on this device after signing in: its meals come back
/// from the server, or a guest's move to it. Until then, someone without meals
/// must not start the survey.
final accountOpenerProvider = AsyncNotifierProvider<AccountOpener, void>(
  AccountOpener.new,
);

class AccountOpener extends AsyncNotifier<void> {
  @override
  Future<void> build() async {
    final session = ref.watch(sessionProvider);
    if (session is SignedOut) return;
    if (session is! SignedIn) {
      final result = await ref.watch(syncRepositoryProvider).openGuest();
      if (ref.mounted && result.orThrow) ref.invalidate(mealSettingsProvider);
      return;
    }

    final cancelled = Completer<void>();
    ref.onDispose(cancelled.complete);
    // Track progress inside this notifier's AsyncLoading.progress so nothing
    // mutates another provider while building.
    var isBuilding = true;
    void report(AccountOpeningProgress progress) {
      if (isBuilding || !ref.mounted) return;
      state = AsyncLoading(progress: progress.fraction);
    }

    final work = ref
        .watch(syncRepositoryProvider)
        .openAccount(
          session.userId,
          cancelled: cancelled.future,
          onStep: (step) => report(AccountOpeningProgress(step: step)),
          onProgress: (progress) => report(
            AccountOpeningProgress(
              step: AccountOpeningStep.downloading,
              downloadProgress: progress,
            ),
          ),
        );
    isBuilding = false;
    final result = await work;
    if (!ref.mounted) return;
    final isRestored = result.orThrow;

    // They may have moved with a guest's meals.
    ref.invalidate(mealSettingsProvider);
    if (!isRestored) return;
    // The survey asked this on the other device.
    await ref
        .read(mealSettingsProvider.notifier)
        .save(
          ref
              .read(mealSettingsProvider)
              .copyWith(hasChosenMarking: true, hasChosenPayments: true),
        );
  }
}
