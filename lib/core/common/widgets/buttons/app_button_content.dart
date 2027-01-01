import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/feedback/app_spinner.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Covers the label with a spinner while loading, so the button keeps its size
/// and screen readers still read the label.
class AppButtonContent extends StatelessWidget {
  const AppButtonContent({
    required this.label,
    required this.icon,
    required this.isIconLast,
    required this.trailingIcon,
    required this.isLoading,
    super.key,
  });

  final String label;
  final Widget? icon;
  final bool isIconLast;
  final Widget? trailingIcon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) => Stack(
    alignment: Alignment.center,
    children: [
      Visibility.maintain(
        visible: !isLoading,
        child: Row(
          mainAxisSize: trailingIcon == null
              ? MainAxisSize.min
              : MainAxisSize.max,
          spacing: AppSpacing.sm,
          children: [
            if (!isIconLast) ?icon,
            if (trailingIcon == null)
              Flexible(child: Text(label, textAlign: TextAlign.center))
            else ...[
              Expanded(child: Text(label)),
              ?trailingIcon,
            ],
            if (isIconLast) ?icon,
          ],
        ),
      ),
      if (isLoading) AppSpinner(color: IconTheme.of(context).color),
    ],
  );
}
