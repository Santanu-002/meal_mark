import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_icon.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';

/// The meals of a day in a week.
class CalendarDayIcons extends StatelessWidget {
  const CalendarDayIcons(this.dayMeals, {required this.colorOf, super.key});

  final List<DayMeal> dayMeals;
  final Color Function(DayMeal item) colorOf;

  @override
  Widget build(BuildContext context) => Column(
    spacing: AppSpacing.xs,
    children: [
      for (final item in dayMeals)
        MarkIcon(item.state, icon: item.meal.icon.data, color: colorOf(item)),
    ],
  );
}
