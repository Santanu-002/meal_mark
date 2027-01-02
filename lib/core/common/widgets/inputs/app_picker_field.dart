import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/common/widgets/buttons/app_icon_button.dart';
import 'package:meal_mark/core/common/widgets/inputs/labeled_field.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// A field that opens a dialog to pick its value. `AppDateField` and
/// `AppTimeField` build on it.
class AppPickerField<T extends Object> extends StatelessWidget {
  const AppPickerField({
    required this.label,
    required this.value,
    required this.icon,
    required this.format,
    required this.pick,
    required this.onChanged,
    this.hint = AppStrings.select,
    this.onCleared,
    this.validator,
    this.isEnabled = true,
    super.key,
  });

  final String label;
  final T? value;

  /// Shown until there is a [value].
  final String hint;
  final IconData icon;
  final String Function(T value) format;

  /// Opens the dialog. Returns null if the user closes it.
  final Future<T?> Function() pick;
  final ValueChanged<T> onChanged;

  /// Shows a button that empties the field.
  final VoidCallback? onCleared;
  final FormFieldValidator<T>? validator;

  /// If not, it cannot be opened and is not validated.
  final bool isEnabled;

  Future<void> _open(FormFieldState<T> field) async {
    final picked = await pick();
    if (picked == null || !field.mounted) return;
    AppHaptic.selection.play();
    field.didChange(picked);
    onChanged(picked);
  }

  @override
  Widget build(BuildContext context) => LabeledField(
    label: label,
    isEnabled: isEnabled,
    child: FormField<T>(
      // The field keeps its first value and error unless its key changes.
      key: ValueKey((value, isEnabled)),
      initialValue: value,
      validator: isEnabled ? validator : null,
      builder: (field) => Semantics(
        button: true,
        enabled: isEnabled,
        child: InkWell(
          borderRadius: AppRadius.md,
          onTap: isEnabled ? AppHaptic.tap.on(() => _open(field)) : null,
          child: InputDecorator(
            isEmpty: field.value == null,
            decoration: InputDecoration(
              enabled: isEnabled,
              hintText: hint,
              errorText: field.errorText,
              suffixIcon: field.value == null || onCleared == null || !isEnabled
                  ? Icon(icon)
                  : AppIconButton(
                      label: AppStrings.clear,
                      icon: AppIcons.close,
                      onPressed: onCleared,
                    ),
            ),
            child: switch (field.value) {
              final value? => Text(
                format(value),
                style: context.textTheme.bodyLarge,
              ),
              null => null,
            },
          ),
        ),
      ),
    ),
  );
}
