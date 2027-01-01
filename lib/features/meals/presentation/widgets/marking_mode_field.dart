import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';

/// Chooses between automatic marking and by hand.
class MarkingModeField extends StatelessWidget {
  const MarkingModeField({
    required this.isAutomatic,
    required this.onChanged,
    super.key,
  });

  /// Null if neither is chosen.
  final bool? isAutomatic;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => AppOptionGroup(
    value: isAutomatic,
    options: const [true, false],
    titleOf: (isAutomatic) =>
        isAutomatic ? MarkingStrings.automatic : MarkingStrings.byHand,
    messageOf: (isAutomatic) =>
        isAutomatic ? MarkingStrings.automaticHelp : MarkingStrings.byHandHelp,
    onChanged: onChanged,
  );
}
