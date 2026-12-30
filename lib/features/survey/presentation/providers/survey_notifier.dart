import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/survey/domain/entities/survey_draft.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_di_providers.dart';

final surveyProvider =
    NotifierProvider.autoDispose<SurveyNotifier, SurveyDraft>(
      SurveyNotifier.new,
    );

/// The survey's answers. Each change is saved as a draft, and [finish] turns
/// the draft into real meals.
class SurveyNotifier extends Notifier<SurveyDraft> {
  @override
  SurveyDraft build() {
    final ownerId = ref.watch(ownerIdProvider);
    if (ownerId == null) return const SurveyDraft();

    final repository = ref.watch(surveyRepositoryProvider);
    listenSelf((previous, next) {
      if (previous != null) repository.saveDraft(ownerId, next).ignore();
    });
    return repository.getDraft(ownerId) ?? const SurveyDraft();
  }

  void goTo(SurveyStep step) => state = state.copyWith(step: step);

  void saveMeal(Meal meal) =>
      setMeals(_upsert(state.meals, meal, (meal) => meal.id));

  void setMeals(List<Meal> meals) => state = state.copyWith(meals: meals);

  void removeMeal(String mealId) => setMeals([
    for (final meal in state.meals)
      if (meal.id != mealId) meal,
  ]);

  /// Suggests the first vendor for every meal, as most people have one.
  void saveVendor(Vendor vendor) => state = state.copyWith(
    vendors: _upsert(state.vendors, vendor, (vendor) => vendor.id),
    meals: state.vendors.isEmpty
        ? [for (final meal in state.meals) meal.withVendor(vendor.id)]
        : state.meals,
  );

  void removeVendor(String vendorId) => state = state.copyWith(
    vendors: [
      for (final vendor in state.vendors)
        if (vendor.id != vendorId) vendor,
    ],
    meals: [for (final meal in state.meals) meal.withoutVendor(vendorId)],
  );

  /// The router then opens home, as there are meals.
  Future<void> finish() async {
    final ownerId = ref.read(ownerIdProvider)!;
    final repository = ref.read(surveyRepositoryProvider);
    final today = ref.read(todayProvider);
    final isSaved = await ref
        .read(mealEditorProvider.notifier)
        .saveSetup(
          meals: [
            for (final meal in state.meals) meal.copyWith(startsOn: today),
          ],
          vendors: state.vendors,
        );
    if (isSaved) await repository.removeDraft(ownerId);
  }

  static List<T> _upsert<T>(
    List<T> items,
    T item,
    String Function(T item) idOf,
  ) {
    final index = items.indexWhere((other) => idOf(other) == idOf(item));
    return index < 0 ? [...items, item] : ([...items]..[index] = item);
  }
}
