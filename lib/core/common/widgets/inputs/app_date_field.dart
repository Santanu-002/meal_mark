import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/inputs/app_picker_field.dart';
import 'package:meal_mark/core/common/widgets/inputs/pick_date.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';

/// Picks a calendar date between [firstDate] and [lastDate].
class AppDateField extends StatelessWidget {
  const AppDateField({
    required this.label,
    required this.value,
    required this.firstDate,
    required this.lastDate,
    required this.onChanged,
    this.onCleared,
    this.validator,
    this.isEnabled = true,
    super.key,
  });

  final String label;
  final DateTime? value;
  final DateTime firstDate;
  final DateTime lastDate;

  /// Gets a `dateOnly` date.
  final ValueChanged<DateTime> onChanged;

  /// Shows a button that empties the field.
  final VoidCallback? onCleared;
  final FormFieldValidator<DateTime>? validator;
  final bool isEnabled;

  /// A [validator] for a date that has to be chosen.
  static String? required(DateTime? date) =>
      date == null ? AppStrings.dateRequired : null;

  @override
  Widget build(BuildContext context) => AppPickerField(
    label: label,
    value: value,
    hint: AppStrings.select,
    icon: AppIcons.calendar,
    format: context.localizations.formatShortDate,
    pick: () => pickDate(
      context,
      value: value,
      firstDate: firstDate,
      lastDate: lastDate,
    ),
    onChanged: onChanged,
    onCleared: onCleared,
    validator: validator,
    isEnabled: isEnabled,
  );
}
