import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/theme/app_tokens.dart';

/// Turns inside a button or tile, as large as an icon, while something runs.
class AppSpinner extends StatelessWidget {
  const AppSpinner({this.color, super.key});

  final Color? color;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: AppSizes.icon,
    child: CircularProgressIndicator(color: color),
  );
}
