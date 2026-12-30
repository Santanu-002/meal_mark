import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';

/// A small action among several, such as a suggestion to add.
class AppActionChip extends StatelessWidget {
  const AppActionChip({
    required this.label,
    required this.icon,
    required this.onPressed,
    super.key,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => ActionChip(
    avatar: Icon(icon),
    label: Text(label),
    onPressed: AppHaptic.tap.on(onPressed),
  );
}
