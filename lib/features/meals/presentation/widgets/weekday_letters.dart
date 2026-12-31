import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';

/// The first letter of each weekday, above the dates of a calendar.
class WeekdayLetters extends StatelessWidget {
  const WeekdayLetters({super.key});

  @override
  Widget build(BuildContext context) {
    final names = MaterialLocalizations.of(context);
    final style = context.textTheme.labelMedium?.copyWith(
      color: context.colors.brandText,
      fontWeight: FontWeight.w600,
    );

    return ExcludeSemantics(
      child: Row(
        children: [
          for (var day = 0; day < DateTime.daysPerWeek; day++)
            Expanded(
              child: Text(
                names.narrowWeekdays[(names.firstDayOfWeekIndex + day) %
                    DateTime.daysPerWeek],
                textAlign: TextAlign.center,
                style: style,
              ),
            ),
        ],
      ),
    );
  }
}
