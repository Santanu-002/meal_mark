import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/common/mixins/action_runner.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/domain/repositories/meal_repository.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/plan_changer.dart';

final mealEditorProvider = AsyncNotifierProvider<MealEditorNotifier, void>(
  MealEditorNotifier.new,
);

/// Changes the user's meals and vendors.
class MealEditorNotifier extends AsyncNotifier<void>
    with ActionRunner, PlanChanger {
  MealRepository get _repository => ref.read(mealRepositoryProvider);

  String get _ownerId => ref.read(ownerIdProvider)!;

  @override
  FutureOr<void> build() {}

  Future<bool> saveSetup({
    required List<Meal> meals,
    required List<Vendor> vendors,
    List<HolidayRule> rules = const [],
  }) => changePlan(
    () => _repository.saveSetup(
      _ownerId,
      meals: meals,
      vendors: vendors,
      rules: rules,
    ),
  );

  /// Marks all [meals] automatically from now on.
  Future<bool> markAutomatically(List<Meal> meals) {
    final now = DateTime.now();
    return saveSetup(
      meals: [for (final meal in meals) meal.markedFrom(now)],
      vendors: const [],
    );
  }

  Future<void> saveMeal(Meal meal) =>
      changePlan(() => _repository.saveMeal(_ownerId, meal));

  Future<void> reorderMeals(List<Meal> meals) =>
      run(() => _repository.reorderMeals([for (final meal in meals) meal.id]));

  Future<void> archiveMeal(String mealId) =>
      changePlan(() => _repository.archiveMeal(mealId));

  Future<void> saveVendor(Vendor vendor, List<Meal> meals) =>
      changePlan(() => _repository.saveVendor(_ownerId, vendor, meals: meals));

  Future<void> archiveVendor(String vendorId) =>
      changePlan(() => _repository.archiveVendor(vendorId));
}
