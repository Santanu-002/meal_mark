import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/inputs/app_option_tile.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Asks for one of a few large answers. Without a [value], it is required
/// before the form can be saved.
class AppOptionGroup<T extends Object> extends StatelessWidget {
  const AppOptionGroup({
    required this.value,
    required this.options,
    required this.titleOf,
    required this.messageOf,
    required this.onChanged,
    this.requiredMessage,
    super.key,
  });

  final T? value;
  final List<T> options;
  final String Function(T option) titleOf;
  final String Function(T option) messageOf;
  final ValueChanged<T> onChanged;

  /// Shown when nothing is chosen.
  final String? requiredMessage;

  @override
  Widget build(BuildContext context) => FormField<T>(
    initialValue: value,
    autovalidateMode: AutovalidateMode.onUserInteractionIfError,
    validator: (chosen) => chosen == null ? requiredMessage : null,
    builder: (field) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        for (final option in options)
          AppOptionTile(
            title: titleOf(option),
            message: messageOf(option),
            isSelected: option == value,
            onSelected: () {
              field.didChange(option);
              onChanged(option);
            },
          ),
        if (field.errorText case final error?)
          Text(
            error,
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colorScheme.error,
            ),
          ),
      ],
    ),
  );
}
