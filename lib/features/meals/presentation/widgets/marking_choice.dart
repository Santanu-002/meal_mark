import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/marking.dart';
import 'package:meal_mark/features/meals/presentation/widgets/auto_delay_dropdown.dart';
import 'package:meal_mark/features/meals/presentation/widgets/notify_field.dart';

/// Chooses how all meals are marked, in the survey and in the settings. It
/// reaches the edges, and adds its own padding at the sides.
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
    children: [
      SidePadding(
        child: AppOptionGroup(
          value: isUndecided ? null : marking.isAutomatic,
          options: const [true, false],
          titleOf: (isAutomatic) =>
              isAutomatic ? MarkingStrings.automatic : MarkingStrings.byHand,
          messageOf: (isAutomatic) => isAutomatic
              ? MarkingStrings.automaticHelp
              : MarkingStrings.byHandHelp,
          onChanged: (isAutomatic) =>
              onChanged(marking.copyWith(isAutomatic: isAutomatic)),
        ),
      ),
      if (marking.isAutomatic && !isUndecided) ...[
        const SizedBox(height: AppSpacing.lg),
        SidePadding(
          child: AutoDelayDropdown(
            minutes: marking.autoDelay,
            onChanged: (minutes) =>
                onChanged(marking.copyWith(autoDelay: minutes)),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        NotifyField(
          value: marking.notifies,
          onChanged: (notifies) =>
              onChanged(marking.copyWith(notifies: notifies)),
        ),
      ],
    ],
  );
}
