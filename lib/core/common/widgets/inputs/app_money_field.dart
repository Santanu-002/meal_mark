import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/inputs/app_text_field.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/money_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Asks for an amount in rupees, and gives it in paise.
class AppMoneyField extends StatefulWidget {
  const AppMoneyField({
    required this.label,
    required this.initialPaise,
    required this.onChanged,
    this.helper,
    this.isRequired = true,
    this.canBeZero = false,
    this.autofocus = false,
    super.key,
  });

  final String label;
  final String? helper;

  /// What it starts with. It keeps what the user types after that.
  final int? initialPaise;

  /// Gets null while there is no valid amount.
  final ValueChanged<int?> onChanged;
  final bool isRequired;
  final bool canBeZero;
  final bool autofocus;

  @override
  State<AppMoneyField> createState() => _AppMoneyFieldState();
}

class _AppMoneyFieldState extends State<AppMoneyField> {
  late final _text = TextEditingController(
    text: widget.initialPaise?.asPlainRupees,
  );

  /// Up to a crore, with two decimals.
  static final _amount = RegExp(r'^\d{0,7}(\.\d{0,2})?$');

  /// Accepts a pasted `₹1,200`, and ignores what would not be an amount.
  static final _formatter = TextInputFormatter.withFunction((before, after) {
    final text = after.text.replaceAll(RegExp(r'[₹,\s]'), '');
    if (!_amount.hasMatch(text)) return before;
    return text == after.text
        ? after
        : TextEditingValue(
            text: text,
            selection: TextSelection.collapsed(offset: text.length),
          );
  });

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  String? _validate(String? text) {
    if (text == null || text.trim().isEmpty) {
      return widget.isRequired ? AppStrings.amountRequired : null;
    }
    return switch (parseRupees(text)) {
      null => AppStrings.amountInvalid,
      0 when !widget.canBeZero => AppStrings.amountRequired,
      _ => null,
    };
  }

  @override
  Widget build(BuildContext context) => AppTextField(
    label: widget.label,
    helper: widget.helper,
    hint: AppStrings.amountHint,
    prefix: const Icon(AppIcons.rupee, size: AppSizes.icon),
    controller: _text,
    autofocus: widget.autofocus,
    keyboardType: const TextInputType.numberWithOptions(decimal: true),
    textInputAction: TextInputAction.done,
    inputFormatters: [_formatter],
    validator: _validate,
    onChanged: (text) => widget.onChanged(parseRupees(text)),
  );
}
