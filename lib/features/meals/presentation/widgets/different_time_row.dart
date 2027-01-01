import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/presentation/widgets/time_button.dart';
import 'package:meal_mark/features/meals/presentation/widgets/weekday_menu_button.dart';

/// A weekday with its own time. The day, the time and the row can be changed.
class DifferentTimeRow extends StatelessWidget {
  const DifferentTimeRow({
    required this.weekday,
    required this.minute,
    required this.otherWeekdays,
    required this.onWeekdayChanged,
    required this.onMinuteChanged,
    required this.onRemoved,
    super.key,
  });

  final int weekday;
  final int? minute;

  /// The days it can move to.
  final List<int> otherWeekdays;
  final ValueChanged<int> onWeekdayChanged;
  final ValueChanged<int> onMinuteChanged;
  final VoidCallback onRemoved;

  @override
  Widget build(BuildContext context) {
    final day = WeekdayMenuButton(
      weekday: weekday,
      otherWeekdays: otherWeekdays,
      onChanged: onWeekdayChanged,
    );
    final time = TimeButton(
      isField: true,
      minute: minute,
      onChanged: onMinuteChanged,
    );

    return Row(
      children: [
        Expanded(
          child: SideBySide(first: day, second: time),
        ),
        AppIconButton(
          label: MealsStrings.removeDifferentTime,
          icon: AppIcons.close,
          onPressed: onRemoved,
        ),
      ],
    );
  }
}
