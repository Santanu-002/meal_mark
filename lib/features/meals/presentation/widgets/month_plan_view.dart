import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';

/// Loads the plan of the month that starts on [month].
class MonthPlanView extends ConsumerWidget {
  const MonthPlanView({required this.month, required this.builder, super.key});

  final DateTime month;
  final Widget Function(MealPlan plan) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) => AsyncView(
    value: ref.watch(monthPlanProvider(month)),
    onRetry: () => ref
      ..invalidate(mealsProvider)
      ..invalidate(monthMarksProvider),
    builder: builder,
  );
}
