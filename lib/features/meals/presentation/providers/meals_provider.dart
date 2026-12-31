import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/providers/meal_settings_notifier.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';

/// All the user's meals, including archived ones. Empty until the survey is
/// done, and when signed out.
final mealsProvider = StreamProvider<List<Meal>>((ref) async* {
  final ownerId = ref.watch(ownerIdProvider);
  final meals = ref.watch(mealRepositoryProvider);
  final guestMeals = ref.watch(guestMealsRepositoryProvider);
  if (ownerId == null) {
    yield const [];
    return;
  }

  // Someone who starts as a guest and then signs in keeps their meals.
  if (ownerId != Guest.id) {
    final result = await guestMeals.moveToEmptyAccount(ownerId);
    result.getOrElse((failure) => throw failure);
    // Their settings may have moved too.
    ref.invalidate(mealSettingsProvider);
  }
  yield* meals.watchMeals(ownerId);
});

final activeMealsProvider = Provider<List<Meal>>(
  (ref) => [
    for (final meal in ref.watch(mealsProvider).value ?? const <Meal>[])
      if (!meal.isArchived) meal,
  ],
);

/// Whether to offer automatic marking, which the survey did not always ask.
final offersMarkingProvider = Provider<bool>((ref) {
  final meals = ref.watch(activeMealsProvider);
  return !ref.watch(mealSettingsProvider).hasChosenMarking &&
      meals.isNotEmpty &&
      meals.none((meal) => meal.isAutomatic);
});

/// All the user's vendors, including archived ones.
final vendorsProvider = StreamProvider<List<Vendor>>((ref) {
  final ownerId = ref.watch(ownerIdProvider);
  return ownerId == null
      ? Stream.value(const [])
      : ref.watch(mealRepositoryProvider).watchVendors(ownerId);
});

final activeVendorsProvider = Provider<List<Vendor>>(
  (ref) => [
    for (final vendor in ref.watch(vendorsProvider).value ?? const <Vendor>[])
      if (!vendor.isArchived) vendor,
  ],
);

/// For showing any vendor, including archived ones.
final vendorsByIdProvider = Provider<Map<String, Vendor>>(
  (ref) => (ref.watch(vendorsProvider).value ?? const <Vendor>[]).associateBy(
    (vendor) => vendor.id,
  ),
);
