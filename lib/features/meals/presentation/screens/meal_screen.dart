import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_form.dart';

/// Adds a meal, or edits the one with [mealId].
class MealScreen extends ConsumerWidget {
  const MealScreen({this.mealId, super.key});

  final String? mealId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editor = ref.read(mealEditorProvider.notifier);

    return AsyncView(
      value: ref.watch(mealsProvider),
      onRetry: () => ref.invalidate(mealsProvider),
      loading: const AppScaffold(body: ListSkeleton()),
      builder: (_) {
        final meals = ref.watch(activeMealsProvider);
        return MealForm(
          meal: meals.firstOrNullWhere((meal) => meal.id == mealId),
          others: meals.where((meal) => meal.id != mealId),
          vendors: ref.watch(activeVendorsProvider),
          onSaved: editor.saveMeal,
          onRemoved: (meal) => editor.archiveMeal(meal.id),
        );
      },
    );
  }
}
