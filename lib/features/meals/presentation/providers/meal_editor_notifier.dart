import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/common/mixins/action_runner.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/marking.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/domain/repositories/meal_repository.dart';
import 'package:meal_mark/features/meals/presentation/providers/meal_settings_notifier.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_provider.dart';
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

  /// Marks all meals the same way from now on.
  Future<void> markAll(Marking marking) =>
      _setMarking(ref.read(activeMealsProvider), marking);

  /// Marks [meal] this way from now on.
  Future<void> setMarkingOf(Meal meal, Marking marking) =>
      _setMarking([meal], marking);

  Future<void> _setMarking(List<Meal> meals, Marking marking) async {
    final now = DateTime.now();
    final isSaved = await saveSetup(
      meals: [for (final meal in meals) marking.applyTo(meal, now)],
      vendors: const [],
    );
    if (!isSaved || !ref.mounted) return;

    // Home need not ask any more.
    final settings = ref.read(mealSettingsProvider);
    await ref
        .read(mealSettingsProvider.notifier)
        .save(settings.copyWith(hasChosenMarking: true));
  }

  /// Tells the user of every automatic mark. Meals marked by hand stay as they
  /// are.
  Future<void> notifyOfAll() => saveSetup(
    meals: [
      for (final meal in ref.read(activeMealsProvider))
        if (meal.isAutomatic) meal.copyWith(notifiesWhenMarked: true),
    ],
    vendors: const [],
  );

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
