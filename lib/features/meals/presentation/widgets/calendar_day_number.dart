import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';

/// The date above the meals of a day in the calendar.
class CalendarDayNumber extends StatelessWidget {
  const CalendarDayNumber(this.day, {super.key});

  final int day;

  @override
  Widget build(BuildContext context) => Text(
    '$day',
    // Only as tall as its digits, so that the space above them matches the
    // space below the meals.
    style: context.textTheme.titleMedium?.copyWith(
      height: 0.7,
      leadingDistribution: TextLeadingDistribution.even,
    ),
  );
}
