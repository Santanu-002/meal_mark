import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_form.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_history_list.dart';

/// Changes the mark of a meal on a date, and shows its history.
class MarkSheet extends ConsumerWidget {
  const MarkSheet({required this.mealId, required this.date, super.key});

  final String mealId;
  final DateTime date;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plan = ref.watch(mealPlanProvider(date.wholeMonth)).value;
    final dayMeal = plan?.find(mealId, date);
    if (dayMeal == null) return const SizedBox.shrink();

    final history =
        ref.watch(markHistoryProvider(date)).value?[mealId] ??
        const <MarkChange>[];

    return AppSheet(
      title: dayMeal.meal.name,
      subtitle: context.localizations.formatFullDate(date),
      hasSidePadding: false,
      children: [
        MarkForm(dayMeal, history: history),
        if (history.isNotEmpty) SidePadding(child: MarkHistoryList(history)),
      ],
    );
  }
}
