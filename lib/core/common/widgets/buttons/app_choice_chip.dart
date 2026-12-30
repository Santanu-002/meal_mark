import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';

/// One of several short text options. For pictures, use `AppChoiceButton`.
class AppChoiceChip extends StatelessWidget {
  const AppChoiceChip({
    required this.label,
    required this.isSelected,
    required this.onSelected,
    super.key,
  });

  final String label;
  final bool isSelected;

  /// Gets false when the selected chip is tapped again.
  final ValueChanged<bool> onSelected;

  @override
  Widget build(BuildContext context) => ChoiceChip(
    label: Text(label),
    selected: isSelected,
    onSelected: AppHaptic.selection.onValue(onSelected),
  );
}
