import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';

/// Names a meal or provider, which no other one may share.
class NameField extends StatelessWidget {
  const NameField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.maxLength,
    required this.takenNames,
    required this.prefix,
    super.key,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final int maxLength;
  final Iterable<String> takenNames;

  /// A `LookButton`.
  final Widget prefix;

  String? _validate(String? value) {
    final name = value.orEmpty().trim().toLowerCase();
    if (name.isEmpty) return MealsStrings.nameRequired;
    return takenNames.any((taken) => taken.toLowerCase() == name)
        ? MealsStrings.nameTaken
        : null;
  }

  @override
  Widget build(BuildContext context) => AppTextField(
    label: label,
    hint: hint,
    prefix: prefix,
    controller: controller,
    maxLength: maxLength,
    textInputAction: TextInputAction.done,
    validator: _validate,
  );
}
