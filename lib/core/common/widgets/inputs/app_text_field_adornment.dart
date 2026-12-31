import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';

/// Makes short text match how the field already shows icons.
class AppTextFieldAdornment extends StatelessWidget {
  const AppTextFieldAdornment({
    required this.isEnabled,
    required this.child,
    super.key,
  });

  final bool isEnabled;
  final Widget child;

  @override
  Widget build(BuildContext context) => Center(
    widthFactor: 1,
    heightFactor: 1,
    child: DefaultTextStyle.merge(
      style: TextStyle(
        color: isEnabled
            ? context.colorScheme.onSurfaceVariant
            : context.theme.disabledColor,
      ),
      child: child,
    ),
  );
}
