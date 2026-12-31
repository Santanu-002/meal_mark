import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/money_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_sheet.dart';
import 'package:meal_mark/features/payments/constants/bills_strings.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/bill.dart';
import 'package:meal_mark/features/payments/presentation/widgets/show_entry_sheet.dart';

/// One line of a bill. Tapping it opens the meal or entry, to see its history
/// or change it.
class BillLineTile extends ConsumerWidget {
  const BillLineTile(this.line, {required this.vendorId, super.key});

  final BillLine line;
  final String vendorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meals = ref.watch(mealsProvider).value ?? const [];
    final (title, details) = switch (line) {
      MealLine(:final mark, :final dish) => (
        meals.firstOrNullWhere((meal) => meal.id == mark.mealId)?.name ?? '',
        [
          if (mark.status == MarkStatus.skipped)
            mark.isCharged ? MealsStrings.stillCharged : MealsStrings.skipped
          else
            MealsStrings.platesOf(mark.halfPlates),
          ?dish,
        ],
      ),
      EntryLine(:final entry) => (
        PaymentsStrings.kindOf(entry.kind),
        [?entry.note],
      ),
    };

    return AppCardTile(
      title: title,
      subtitle: Text(
        [
          MaterialLocalizations.of(context).formatMediumDate(line.date),
          ...details,
        ].join(' · '),
      ),
      trailing: Padding(
        padding: const EdgeInsets.only(right: AppSpacing.sm),
        child: Text(
          line.paise?.asRupees ?? BillsStrings.noPrice,
          style: context.textTheme.titleMedium,
        ),
      ),
      onTap: () => switch (line) {
        MealLine(:final mark) => showAppSheet(
          context,
          MarkSheet(mealId: mark.mealId, date: mark.date),
        ),
        EntryLine(:final entry) => showEntrySheet(
          context,
          ref,
          vendorId: vendorId,
          kinds: [entry.kind],
          entry: entry,
        ),
      },
    );
  }
}
