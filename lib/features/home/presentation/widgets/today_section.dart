import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/app/router/routes/app_route.dart';
import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/day_meals.dart';

/// Today's meals, ready to mark.
class TodaySection extends ConsumerWidget {
  const TodaySection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // While they load or fail to, DayMeals shows it.
    final hasNoMeals =
        ref.watch(mealsProvider.select((meals) => meals.hasValue)) &&
        ref.watch(activeMealsProvider.select((meals) => meals.isEmpty));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        Text(MealsStrings.today, style: context.textTheme.headlineMedium),
        if (hasNoMeals)
          AppButton(
            label: MealsStrings.addMeal,
            variant: AppButtonVariant.tonal,
            onPressed: () => context.pushNamed(AppRoute.meals.name),
          )
        else
          DayMeals(
            date: ref.watch(todayProvider),
            vendorId: ref.watch(vendorFilterProvider),
          ),
      ],
    );
  }
}
