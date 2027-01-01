import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/extensions/time_extensions.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';

/// Shows a time, and opens the time picker.
class TimeButton extends StatelessWidget {
  const TimeButton({
    required this.minute,
    required this.onChanged,
    this.isField = false,
    super.key,
  });

  /// Minutes after midnight, if known.
  final int? minute;
  final ValueChanged<int> onChanged;

  /// Looks like a field, with the icon at the far end, rather than a link.
  final bool isField;

  static const _icon = Icon(AppIcons.time);

  Future<void> _pick(BuildContext context) async {
    final time = await showTimePicker(
      context: context,
      initialTime: minute?.asTime ?? TimeOfDay.now(),
    );
    if (time == null || !context.mounted) return;
    AppHaptic.selection.play();
    onChanged(time.minuteOfDay);
  }

  @override
  Widget build(BuildContext context) => AppButton(
    variant: isField ? AppButtonVariant.outlined : AppButtonVariant.plain,
    icon: isField ? null : _icon,
    trailingIcon: isField ? _icon : null,
    label: minute?.asTime.format(context) ?? MealsStrings.setTime,
    onPressed: () => _pick(context),
  );
}
