import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/common/widgets/inputs/labeled_field.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// A field that opens a dialog to pick its value. `AppDateField` and
/// `AppTimeField` build on it.
class AppPickerField<T extends Object> extends StatelessWidget {
  const AppPickerField({
    required this.label,
    required this.value,
    required this.hint,
    required this.icon,
    required this.format,
    required this.pick,
    required this.onChanged,
    this.validator,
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
  final FormFieldValidator<T>? validator;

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
    child: FormField<T>(
      // The field keeps its first value unless its key changes.
      key: ValueKey(value),
      initialValue: value,
      validator: validator,
      builder: (field) => Semantics(
        button: true,
        child: InkWell(
          borderRadius: AppRadius.md,
          onTap: AppHaptic.tap.on(() => _open(field)),
          child: InputDecorator(
            isEmpty: field.value == null,
            decoration: InputDecoration(
              hintText: hint,
              errorText: field.errorText,
              suffixIcon: Icon(icon),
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
