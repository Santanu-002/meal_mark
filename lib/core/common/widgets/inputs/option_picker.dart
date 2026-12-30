import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/inputs/labeled_field.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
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
          Semantics(
            label: labelOf(option),
            selected: option == selected,
            button: true,
            child: Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSpacing.xs),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      width: 2,
                      color: option == selected
                          ? context.colorScheme.primary
                          : Colors.transparent,
                    ),
                  ),
                  child: builder(option),
                ),
                // On top, so that the picture does not hide the splash.
                Positioned.fill(
                  child: Material(
                    type: MaterialType.transparency,
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => onSelected(option),
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}
