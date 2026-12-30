import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/inputs/labeled_field.dart';

/// Picks one of a few [options]. It looks like `AppTextField`.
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
    child: DropdownButtonFormField<T>(
      // The field keeps its first value unless its key changes.
      key: ValueKey(value),
      initialValue: value,
      isExpanded: true,
      items: [
        for (final option in options)
          DropdownMenuItem(
            value: option,
            child: Text(labelOf(option), overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: (option) => onChanged(option as T),
    ),
  );
}
