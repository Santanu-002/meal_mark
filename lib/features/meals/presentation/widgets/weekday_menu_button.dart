import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/meals/presentation/widgets/weekday_names.dart';

/// Shows a weekday, and opens a menu of the others.
class WeekdayMenuButton extends StatelessWidget {
  const WeekdayMenuButton({
    required this.weekday,
    required this.otherWeekdays,
    required this.onChanged,
    super.key,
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
        trailingIcon: const Icon(AppIcons.expand),
        label: names.shortWeekdayName(weekday),
        onPressed: otherWeekdays.isEmpty
            ? null
            : () => menu.isOpen ? menu.close() : menu.open(),
      ),
    );
  }
}
