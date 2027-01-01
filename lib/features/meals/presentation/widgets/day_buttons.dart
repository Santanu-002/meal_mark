import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';

/// Goes to the day before [date] and the one after it, by their dates.
class DayButtons extends ConsumerWidget {
  const DayButtons({required this.date, required this.onMoved, super.key});

  final DateTime date;

  /// Gets -1 for the day before, and 1 for the next.
  final ValueChanged<int> onMoved;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(todayProvider);
    String labelOf(DateTime date) => date == today
        ? MealsStrings.today
        : context.localizations.formatMediumDate(date);

    return SideBySide(
      first: Tooltip(
        message: MealsStrings.previousDay,
        child: AppButton(
          variant: AppButtonVariant.soft,
          icon: const Icon(AppIcons.previous),
          label: labelOf(date.plusDays(-1)),
          onPressed: () => onMoved(-1),
        ),
      ),
      second: Tooltip(
        message: MealsStrings.nextDay,
        child: AppButton(
          variant: AppButtonVariant.tonal,
          icon: const Icon(AppIcons.next),
          isIconLast: true,
          label: labelOf(date.plusDays(1)),
          onPressed: () => onMoved(1),
        ),
      ),
    );
  }
}
