import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/buttons/app_choice_button.dart';
import 'package:meal_mark/core/common/widgets/inputs/labeled_field.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Picks one of several [options] shown as pictures, such as icons or colors.
class OptionPicker<T> extends StatelessWidget {
  const OptionPicker({
    required this.label,
    required this.selected,
    required this.options,
    required this.labelOf,
    required this.builder,
    required this.onSelected,
    super.key,
  });

  final String label;
  final T selected;
  final List<T> options;

  /// Read by screen readers.
  final String Function(T option) labelOf;
  final Widget Function(T option) builder;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) => LabeledField(
    label: label,
    child: Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: [
        for (final option in options)
          AppChoiceButton(
            label: labelOf(option),
            isSelected: option == selected,
            onPressed: () => onSelected(option),
            child: builder(option),
          ),
      ],
    ),
  );
}
