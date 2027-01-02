import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/common/mixins/action_runner.dart';
import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/repositories/guest_meals_repository.dart';
import 'package:meal_mark/features/meals/presentation/providers/meal_settings_notifier.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/plan_changer.dart';

/// Whether a signed-in user must choose between the guest's meals and theirs.
final hasGuestMealsProvider = StreamProvider<bool>((ref) {
  final ownerId = ref.watch(ownerIdProvider);
  return ownerId == null || ownerId == Guest.id
      ? Stream.value(false)
      : ref.watch(guestMealsRepositoryProvider).watchHasMeals();
});

final guestMealsProvider = AsyncNotifierProvider<GuestMealsNotifier, void>(
  GuestMealsNotifier.new,
);

class GuestMealsNotifier extends AsyncNotifier<void>
    with ActionRunner, PlanChanger {
  GuestMealsRepository get _repository =>
      ref.read(guestMealsRepositoryProvider);

  @override
  FutureOr<void> build() {}

  Future<void> useGuestMeals() => changePlan(() async {
    final result = await _repository.replaceAccountMeals(
      ref.read(ownerIdProvider)!,
    );
    ref.invalidate(mealSettingsProvider);
    return result;
  });

  Future<void> keepAccountMeals() => run(_repository.dismiss);

  /// Throws if it fails, as the meals would be out of sight.
  Future<void> moveToGuest() async {
    final ownerId = ref.read(ownerIdProvider);
    if (ownerId == null || ownerId == Guest.id) return;
    (await _repository.moveToGuest(ownerId)).orThrow;
  }
}
