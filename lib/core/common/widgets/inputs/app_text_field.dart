import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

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
    this.prefix,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onSaved,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.inputFormatters,
    this.maxLength,
    this.autofocus = false,
    super.key,
  });

  /// Stays above the field.
  final String? label;
  final TextEditingController? controller;

  /// For a field without a [controller].
  final String? initialValue;
  final String? hint;
  final String? helper;

  /// An icon or a button inside the field's edge.
  final Widget? prefix;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  /// Runs when the form is submitted.
  final FormFieldSetter<String>? onSaved;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  /// What the device may fill in, from [AutofillHints].
  final Iterable<String>? autofillHints;

  /// What can be typed.
  final List<TextInputFormatter>? inputFormatters;

  /// Stops typing at this length, without showing a counter.
  final int? maxLength;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final prefix = this.prefix;
    final label = this.label;
    final field = TextFormField(
      controller: controller,
      initialValue: initialValue,
      autofocus: autofocus,
      maxLength: maxLength,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      textCapitalization: TextCapitalization.sentences,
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
        prefixIcon: prefix == null
            ? null
            : Center(widthFactor: 1, heightFactor: 1, child: prefix),
        counterText: '',
      ),
    );
    return label == null ? field : LabeledField(label: label, child: field);
  }
}
