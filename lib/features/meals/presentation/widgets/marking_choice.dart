import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/domain/entities/marking.dart';
import 'package:meal_mark/features/meals/presentation/widgets/auto_marking_fields.dart';
import 'package:meal_mark/features/meals/presentation/widgets/marking_mode_field.dart';

/// Chooses how all meals are marked, or one of them. It reaches the edges, and
/// adds its own padding at the sides.
class MarkingChoice extends StatelessWidget {
  const MarkingChoice({
    required this.marking,
    required this.onChanged,
    this.isUndecided = false,
    super.key,
  });

  final Marking marking;
  final ValueChanged<Marking> onChanged;

  /// Whether some meals are automatic and others are not, so that neither is
  /// chosen.
  final bool isUndecided;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.lg,
    children: [
      SidePadding(
        child: MarkingModeField(
          isAutomatic: isUndecided ? null : marking.isAutomatic,
          onChanged: (isAutomatic) =>
              onChanged(marking.copyWith(isAutomatic: isAutomatic)),
        ),
      ),
      if (marking.isAutomatic && !isUndecided)
        AutoMarkingFields(marking: marking, onChanged: onChanged),
    ],
  );
}
