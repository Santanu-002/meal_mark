import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_list.dart';

/// Settings for the user's meals.
class MealsScreen extends ConsumerWidget {
  const MealsScreen({required this.onOpen, super.key});

  /// Null adds one.
  final ValueChanged<Meal?> onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(mealEditorProvider);
    final meals = ref.watch(activeMealsProvider);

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
          onTap: onOpen,
          onReordered: ref.read(mealEditorProvider.notifier).reorderMeals,
          footer: AppButton(
            label: MealsStrings.addMeal,
            variant: AppButtonVariant.tonal,
            icon: const Icon(AppIcons.add),
            onPressed: () => onOpen(null),
          ),
        ),
      ),
    );
  }
}
