import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/presentation/widgets/time_button.dart';
import 'package:meal_mark/features/meals/presentation/widgets/weekday_names.dart';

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
    final day = _DayButton(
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
          icon: Icons.close_rounded,
          onPressed: onRemoved,
        ),
      ],
    );
  }
}

/// Shows a weekday, and opens a menu of the others.
class _DayButton extends StatelessWidget {
  const _DayButton({
    required this.weekday,
    required this.otherWeekdays,
    required this.onChanged,
  });

  final int weekday;
  final List<int> otherWeekdays;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final names = context.localizations;

    return MenuAnchor(
      menuChildren: [
        for (final other in otherWeekdays)
          MenuItemButton(
            onPressed: AppHaptic.selection.on(() => onChanged(other)),
            child: Text(names.weekdayName(other)),
          ),
      ],
      builder: (_, menu, _) => AppButton(
        variant: AppButtonVariant.outlined,
        trailingIcon: const Icon(Icons.expand_more_rounded),
        label: names.shortWeekdayName(weekday),
        onPressed: otherWeekdays.isEmpty
            ? null
            : () => menu.isOpen ? menu.close() : menu.open(),
      ),
    );
  }
}
