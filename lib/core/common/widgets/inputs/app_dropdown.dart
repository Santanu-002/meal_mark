import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/common/widgets/inputs/labeled_field.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Picks one of a few [options] from a menu below the field. It looks like
/// `AppTextField`.
class AppDropdown<T> extends StatefulWidget {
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
  State<AppDropdown<T>> createState() => _AppDropdownState<T>();
}

class _AppDropdownState<T> extends State<AppDropdown<T>> {
  final _menu = _HapticMenuController();

  @override
  Widget build(BuildContext context) => LabeledField(
    label: widget.label,
    child: DropdownMenu<T>(
      menuController: _menu,
      initialSelection: widget.value,
      // Fills the width, and never opens the keyboard.
      expandedInsets: EdgeInsets.zero,
      selectOnly: true,
      menuHeight: AppSizes.menuMaxHeight,
      trailingIcon: const Icon(AppIcons.expand),
      selectedTrailingIcon: const Icon(AppIcons.collapse),
      dropdownMenuEntries: [
        for (final option in widget.options)
          DropdownMenuEntry(
            value: option,
            label: widget.labelOf(option),
            trailingIcon: option == widget.value
                ? const Icon(AppIcons.check, size: AppSizes.icon)
                : null,
          ),
      ],
      onSelected: AppHaptic.selection.onValue(
        (option) => widget.onChanged(option as T),
      ),
    ),
  );
}

/// The menu has no callback for when it opens.
class _HapticMenuController extends MenuController {
  @override
  void open({Offset? position}) {
    AppHaptic.tap.play();
    super.open(position: position);
  }
}
