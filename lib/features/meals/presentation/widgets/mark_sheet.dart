import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_detail_fields.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_history_list.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_status_buttons.dart';
import 'package:meal_mark/features/meals/presentation/widgets/reason_picker.dart';

/// Changes the mark of a meal on a date, and shows its history. Every change
/// saves straight away.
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
    final latest = history.firstOrNull;
    final usualPrice = switch (dayMeal.vendorId) {
      final vendorId? =>
        ref
            .watch(priceListProvider)
            .find(vendorId: vendorId, mealId: mealId, date: date)
            ?.pricePaise,
      null => null,
    };

    return AppSheet(
      title: dayMeal.meal.name,
      subtitle: MaterialLocalizations.of(context).formatFullDate(date),
      hasSidePadding: false,
      children: [
        SidePadding(child: MarkStatusButtons(dayMeal)),
        if (dayMeal.state == DayMealState.eaten ||
            dayMeal.state == DayMealState.upcoming)
          SidePadding(child: MarkDetailFields(dayMeal, usualPrice: usualPrice)),
        // Without a price, or with a fixed amount, it would change nothing.
        if (dayMeal.state == DayMealState.skipped && (usualPrice ?? 0) > 0)
          AppSwitchField(
            label: MealsStrings.stillCharged,
            help: MealsStrings.stillChargedHelp,
            value: dayMeal.isCharged,
            onChanged: (isCharged) => ref
                .read(markProvider.notifier)
                .save(
                  dayMeal
                      .toMark(MarkStatus.skipped)
                      .copyWith(isCharged: isCharged),
                ),
          ),
        if (latest != null &&
            latest.mark.status != MarkStatus.planned &&
            (history.isEdited || latest.mark.status != MarkStatus.eaten))
          SidePadding(child: ReasonPicker(latest, key: ValueKey(latest.id))),
        if (history.isNotEmpty) SidePadding(child: MarkHistoryList(history)),
      ],
    );
  }
}
