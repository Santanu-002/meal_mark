import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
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

  /// Below this, for normal text, the buttons go under each other.
  static const _minWidth = 256.0;

  @override
  Widget build(BuildContext context) {
    final day = _DayButton(
      weekday: weekday,
      otherWeekdays: otherWeekdays,
      onChanged: onWeekdayChanged,
    );
    final time = TimeButton(
      variant: AppButtonVariant.outlined,
      minute: minute,
      onChanged: onMinuteChanged,
    );

    return Row(
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) =>
                constraints.maxWidth <
                    MediaQuery.textScalerOf(context).scale(_minWidth)
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: AppSpacing.sm,
                    children: [day, time],
                  )
                : Row(
                    spacing: AppSpacing.sm,
                    children: [
                      Expanded(child: day),
                      Expanded(child: time),
                    ],
                  ),
          ),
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
    final names = MaterialLocalizations.of(context);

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
