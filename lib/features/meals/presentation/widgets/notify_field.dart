import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/notification_permission_dialog.dart';

/// Turns on a notification for each automatic mark. That needs the phone's
/// permission, so it stays off until the user gives it.
class NotifyField extends ConsumerWidget {
  const NotifyField({
    required this.value,
    required this.onChanged,
    this.hasSidePadding = true,
    super.key,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final bool hasSidePadding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Off is the truth if the user blocked them later.
    final isAllowed = ref.watch(notificationPermissionProvider).value ?? true;

    return AppSwitchField(
      label: MarkingStrings.notify,
      value: value && isAllowed,
      onChanged: (isOn) async {
        final notifies = isOn && await requestNotifications(context, ref);
        if (context.mounted && notifies == isOn) onChanged(isOn);
      },
      hasSidePadding: hasSidePadding,
    );
  }
}
