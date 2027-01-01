import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/domain/entities/marking.dart';
import 'package:meal_mark/features/meals/presentation/widgets/auto_delay_dropdown.dart';
import 'package:meal_mark/features/meals/presentation/widgets/notify_field.dart';

/// When automatic marks are made, and whether the user hears of them. It reaches
/// the edges, for its switch.
class AutoMarkingFields extends StatelessWidget {
  const AutoMarkingFields({
    required this.marking,
    required this.onChanged,
    super.key,
  });

  final Marking marking;
  final ValueChanged<Marking> onChanged;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.lg,
    children: [
      SidePadding(
        child: AutoDelayDropdown(
          minutes: marking.autoDelay,
          onChanged: (minutes) =>
              onChanged(marking.copyWith(autoDelay: minutes)),
        ),
      ),
      NotifyField(
        value: marking.notifies,
        onChanged: (notifies) =>
            onChanged(marking.copyWith(notifies: notifies)),
      ),
    ],
  );
}
