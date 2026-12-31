import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/inputs/app_text_field_adornment.dart';
import 'package:meal_mark/core/common/widgets/inputs/labeled_field.dart';

/// The app's text field. Its colors, borders and states come from `AppTheme`.
///
/// Put it in a [Form] to show the message returned by [validator].
class AppTextField extends StatelessWidget {
  const AppTextField({
    this.label,
    this.controller,
    this.initialValue,
    this.hint,
    this.helper,
    this.errorText,
    this.prefix,
    this.suffix,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onSaved,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.sentences,
    this.autofillHints,
    this.inputFormatters,
    this.maxLength,
    this.maxLines = 1,
    this.autofocus = false,
    this.isEnabled = true,
    super.key,
  });

  /// Stays above the field.
  final String? label;
  final TextEditingController? controller;

  /// For a field without a [controller].
  final String? initialValue;
  final String? hint;
  final String? helper;

  /// An error from outside the form, such as from the API. A message from
  /// [validator] takes its place.
  final String? errorText;

  /// Icons or short text, such as a unit, inside the field's edges.
  final Widget? prefix;
  final Widget? suffix;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  /// Runs when the form is submitted.
  final FormFieldSetter<String>? onSaved;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;

  /// What the device may fill in, from [AutofillHints].
  final Iterable<String>? autofillHints;

  /// What can be typed.
  final List<TextInputFormatter>? inputFormatters;

  /// Stops typing at this length, without showing a counter.
  final int? maxLength;
  final int maxLines;
  final bool autofocus;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final prefix = this.prefix;
    final suffix = this.suffix;
    final label = this.label;
    final field = TextFormField(
      controller: controller,
      initialValue: initialValue,
      enabled: isEnabled,
      autofocus: autofocus,
      maxLength: maxLength,
      maxLines: maxLines,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      textCapitalization: textCapitalization,
      autofillHints: autofillHints,
      inputFormatters: inputFormatters,
      validator: validator,
      onChanged: onChanged,
      onFieldSubmitted: onSubmitted,
      onSaved: onSaved,
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      decoration: InputDecoration(
        hintText: hint,
        helperText: helper,
        errorText: errorText,
        prefixIcon: prefix == null
            ? null
            : AppTextFieldAdornment(isEnabled: isEnabled, child: prefix),
        suffixIcon: suffix == null
            ? null
            : AppTextFieldAdornment(isEnabled: isEnabled, child: suffix),
        counterText: '',
      ),
    );
    return label == null
        ? field
        : LabeledField(label: label, isEnabled: isEnabled, child: field);
  }
}
