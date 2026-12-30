import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/common/mixins/action_runner.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/domain/repositories/meal_repository.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';

final mealEditorProvider = AsyncNotifierProvider<MealEditorNotifier, void>(
  MealEditorNotifier.new,
);

/// Changes the user's meals and vendors.
class MealEditorNotifier extends AsyncNotifier<void> with ActionRunner {
  MealRepository get _repository => ref.read(mealRepositoryProvider);

  String get _ownerId => ref.read(ownerIdProvider)!;

  @override
  FutureOr<void> build() {}

  Future<bool> saveSetup({
    required List<Meal> meals,
    required List<Vendor> vendors,
  }) => run(
    () => _repository.saveSetup(_ownerId, meals: meals, vendors: vendors),
  );

  Future<void> saveMeal(Meal meal) =>
      run(() => _repository.saveMeal(_ownerId, meal));

  Future<void> reorderMeals(List<Meal> meals) =>
      run(() => _repository.reorderMeals([for (final meal in meals) meal.id]));

  Future<void> archiveMeal(String mealId) =>
      run(() => _repository.archiveMeal(mealId));

  Future<void> saveVendor(Vendor vendor, List<Meal> meals) =>
      run(() => _repository.saveVendor(_ownerId, vendor, meals: meals));

  Future<void> archiveVendor(String vendorId) =>
      run(() => _repository.archiveVendor(vendorId));
}
