import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_settings.dart';

/// The dates that show in the calendar, and buttons to change them.
class CalendarHeader extends StatelessWidget {
  const CalendarHeader({
    required this.range,
    required this.view,
    required this.onViewChanged,
    required this.onMoved,
    required this.onBackToToday,
    super.key,
  });

  final DateRange range;
  final CalendarView view;
  final ValueChanged<CalendarView> onViewChanged;

  /// Gets -1 for the month or week before, and 1 for the next.
  final ValueChanged<int> onMoved;

  /// Null while today shows.
  final VoidCallback? onBackToToday;

  @override
  Widget build(BuildContext context) {
    final names = MaterialLocalizations.of(context);
    final isMonth = view == CalendarView.month;

    return Row(
      children: [
        // Shrinks to fit, so that the buttons stay under the finger.
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              isMonth
                  ? names.formatMonthYear(range.from)
                  : '${names.formatShortMonthDay(range.from)} – '
                        '${names.formatShortMonthDay(range.to)}',
              style: context.textTheme.titleLarge,
            ),
          ),
        ),
        if (onBackToToday != null)
          AppIconButton(
            label: MealsStrings.backToToday,
            icon: Icons.today_rounded,
            onPressed: onBackToToday,
          ),
        AppIconButton(
          label: isMonth ? MealsStrings.showWeek : MealsStrings.showMonth,
          icon: isMonth
              ? Icons.calendar_view_week_rounded
              : Icons.calendar_view_month_rounded,
          onPressed: () =>
              onViewChanged(isMonth ? CalendarView.week : CalendarView.month),
        ),
        AppIconButton(
          label: isMonth
              ? MealsStrings.previousMonth
              : MealsStrings.previousWeek,
          icon: Icons.chevron_left_rounded,
          onPressed: () => onMoved(-1),
        ),
        AppIconButton(
          label: isMonth ? MealsStrings.nextMonth : MealsStrings.nextWeek,
          icon: Icons.chevron_right_rounded,
          onPressed: () => onMoved(1),
        ),
      ],
    );
  }
}
