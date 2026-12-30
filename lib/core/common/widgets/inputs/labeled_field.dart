import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Puts [label] above an input. Every input uses it, so they all line up.
class LabeledField extends StatelessWidget {
  const LabeledField({
    required this.label,
    required this.child,
    this.isEnabled = true,
    super.key,
  });

  final String label;
  final Widget child;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    spacing: AppSpacing.sm,
    children: [
      // Screen readers read the label as part of the field instead.
      ExcludeSemantics(
        child: Text(
          label,
          style: context.textTheme.titleSmall?.copyWith(
            color: isEnabled ? null : context.theme.disabledColor,
          ),
        ),
      ),
      Semantics(label: label, child: child),
    ],
  );
}
