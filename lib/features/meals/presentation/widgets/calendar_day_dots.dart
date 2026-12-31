import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_dot.dart';

/// The meals of a day in a month.
class CalendarDayDots extends StatelessWidget {
  const CalendarDayDots(this.dayMeals, {required this.colorOf, super.key});

  /// Two rows of three, on a small phone.
  static const _maxDots = 6;

  final List<DayMeal> dayMeals;
  final Color Function(DayMeal item) colorOf;

  @override
  Widget build(BuildContext context) {
    final hidden = dayMeals.length - _maxDots;

    return Column(
      spacing: AppSpacing.xs,
      children: [
        Wrap(
          spacing: AppSpacing.xxs,
          runSpacing: AppSpacing.xxs,
          alignment: WrapAlignment.center,
          children: [
            for (final item in dayMeals.take(_maxDots))
              MarkDot(item.state, color: colorOf(item)),
          ],
        ),
        if (hidden > 0) Text('+$hidden', style: context.textTheme.labelSmall),
      ],
    );
  }
}
