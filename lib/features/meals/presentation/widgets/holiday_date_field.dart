import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/constants/days_off_strings.dart';

/// Picks one date of days off, which is required.
class HolidayDateField extends StatelessWidget {
  const HolidayDateField({
    required this.label,
    required this.value,
    required this.onChanged,
    this.firstDate,
    this.isEnabled = true,
    super.key,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime> onChanged;
  final DateTime? firstDate;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now().dateOnly;

    return AppDateField(
      label: label,
      value: value,
      isEnabled: isEnabled,
      // Always wide enough for a date that was picked long ago.
      firstDate: firstDate ?? (value ?? today).monthAfter(-12),
      lastDate: today.monthAfter(24),
      validator: (date) => date == null ? DaysOffStrings.dateRequired : null,
      onChanged: onChanged,
    );
  }
}
