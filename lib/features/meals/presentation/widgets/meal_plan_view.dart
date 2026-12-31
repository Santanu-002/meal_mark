import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';

/// Loads the plan of the dates in [range].
class MealPlanView extends ConsumerWidget {
  const MealPlanView({required this.range, required this.builder, super.key});

  final DateRange range;
  final Widget Function(MealPlan plan) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) => AsyncView(
    value: ref.watch(mealPlanProvider(range)),
    onRetry: () => ref
      ..invalidate(mealsProvider)
      ..invalidate(holidayRulesProvider)
      ..invalidate(marksProvider),
    builder: builder,
  );
}
