import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/theme/app_tokens.dart';

/// The buttons that end a page or sheet. The main one fills the space that the
/// other, such as Back or Remove, leaves.
class AppButtonRow extends StatelessWidget {
  const AppButtonRow({required this.primary, this.secondary, super.key});

  final Widget primary;
  final Widget? secondary;

  @override
  Widget build(BuildContext context) => Row(
    spacing: AppSpacing.sm,
    children: [
      ?secondary,
      Expanded(child: primary),
    ],
  );
}
