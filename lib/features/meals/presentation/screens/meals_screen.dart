import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_list.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_sheet.dart';

/// Settings for the user's meals.
class MealsScreen extends ConsumerWidget {
  const MealsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(mealEditorProvider);
    final meals = ref.watch(activeMealsProvider);
    final editor = ref.read(mealEditorProvider.notifier);

    void open([Meal? meal]) => showAppSheet(
      context,
      MealSheet(
        meal: meal,
        others: meals.where((other) => other != meal),
        vendors: ref.read(activeVendorsProvider),
        onSaved: editor.saveMeal,
        onRemoved: (meal) => editor.archiveMeal(meal.id),
      ),
    );

    return AppScaffold(
      title: MealsStrings.meals,
      hasPadding: false,
      body: AsyncView(
        value: ref.watch(mealsProvider),
        onRetry: () => ref.invalidate(mealsProvider),
        loading: const ListSkeleton(padding: AppScaffold.padding),
        builder: (_) => MealList(
          padding: AppScaffold.padding,
          meals: meals,
          onTap: open,
          onReordered: editor.reorderMeals,
          footer: AppButton(
            label: MealsStrings.addMeal,
            variant: AppButtonVariant.tonal,
            icon: const Icon(AppIcons.add),
            onPressed: open,
          ),
        ),
      ),
    );
  }
}
