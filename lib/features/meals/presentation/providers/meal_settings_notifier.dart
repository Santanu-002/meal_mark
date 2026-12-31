import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_settings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_provider.dart';

final mealSettingsProvider =
    NotifierProvider<MealSettingsNotifier, MealSettings>(
      MealSettingsNotifier.new,
    );

/// Whether to offer automatic marking, which the survey did not always ask.
final offersMarkingProvider = Provider<bool>((ref) {
  final meals = ref.watch(activeMealsProvider);
  return !ref.watch(mealSettingsProvider).hasChosenMarking &&
      meals.isNotEmpty &&
      meals.none((meal) => meal.isAutomatic);
});

/// How the user likes to see their meals. Each change is saved.
class MealSettingsNotifier extends Notifier<MealSettings> {
  @override
  MealSettings build() {
    final ownerId = ref.watch(ownerIdProvider);
    return ownerId == null
        ? const MealSettings()
        : ref.watch(mealSettingsRepositoryProvider).getSettings(ownerId);
  }

  Future<void> save(MealSettings settings) async {
    state = settings;
    await ref
        .read(mealSettingsRepositoryProvider)
        .saveSettings(ref.read(ownerIdProvider)!, settings);
  }
}
