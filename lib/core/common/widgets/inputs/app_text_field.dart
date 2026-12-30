import 'package:material_ui/material_ui.dart';

/// The app's text field. Its colors, borders and states come from `AppTheme`.
///
/// Put it in a [Form] to show the message returned by [validator].
class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.label,
    this.controller,
    this.hint,
    this.helper,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.autofillHints,
    this.maxLength,
    this.maxLines = 1,
    this.autofocus = false,
    this.isEnabled = true,
    super.key,
  });

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final String? helper;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final Iterable<String>? autofillHints;

  /// Stops typing at this length, without showing a counter.
  final int? maxLength;
  final int maxLines;
  final bool autofocus;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: controller,
    enabled: isEnabled,
    autofocus: autofocus,
    maxLength: maxLength,
    maxLines: maxLines,
    keyboardType: keyboardType,
    textInputAction: textInputAction,
    textCapitalization: textCapitalization,
    autofillHints: autofillHints,
    validator: validator,
    onChanged: onChanged,
    onFieldSubmitted: onSubmitted,
    onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
    decoration: InputDecoration(
      labelText: label,
      hintText: hint,
      helperText: helper,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      counterText: '',
    ),
  );
}
