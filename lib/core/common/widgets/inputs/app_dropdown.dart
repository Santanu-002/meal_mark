import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/inputs/labeled_field.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Picks one of a few [options] from a menu below the field. It looks like
/// `AppTextField`.
class AppDropdown<T> extends StatelessWidget {
  const AppDropdown({
    required this.label,
    required this.value,
    required this.options,
    required this.labelOf,
    required this.onChanged,
    super.key,
  });

  final String label;
  final T value;
  final List<T> options;
  final String Function(T option) labelOf;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) => LabeledField(
    label: label,
    child: DropdownMenu<T>(
      initialSelection: value,
      // Fills the width, and never opens the keyboard.
      expandedInsets: EdgeInsets.zero,
      selectOnly: true,
      menuHeight: AppSizes.menuMaxHeight,
      trailingIcon: const Icon(Icons.expand_more_rounded),
      selectedTrailingIcon: const Icon(Icons.expand_less_rounded),
      dropdownMenuEntries: [
        for (final option in options)
          DropdownMenuEntry(
            value: option,
            label: labelOf(option),
            trailingIcon: option == value
                ? const Icon(Icons.check_rounded, size: AppSizes.icon)
                : null,
          ),
      ],
      onSelected: (option) => onChanged(option as T),
    ),
  );
}
