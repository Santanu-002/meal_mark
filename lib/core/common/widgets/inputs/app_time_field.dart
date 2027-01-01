import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/inputs/app_picker_field.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/constants/app_strings.dart';

/// Picks a time of day, shown in the phone's 12 or 24 hour format.
class AppTimeField extends StatelessWidget {
  const AppTimeField({
    required this.label,
    required this.value,
    required this.onChanged,
    this.validator,
    super.key,
  });

  final String label;
  final TimeOfDay? value;
  final ValueChanged<TimeOfDay> onChanged;
  final FormFieldValidator<TimeOfDay>? validator;

  @override
  Widget build(BuildContext context) => AppPickerField(
    label: label,
    value: value,
    hint: AppStrings.select,
    icon: AppIcons.time,
    format: (time) => time.format(context),
    pick: () =>
        showTimePicker(context: context, initialTime: value ?? TimeOfDay.now()),
    onChanged: onChanged,
    validator: validator,
  );
}
