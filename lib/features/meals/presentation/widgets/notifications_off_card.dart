import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/presentation/widgets/notification_permission_dialog.dart';

/// Tells the user that the phone blocks the notifications they asked for, such
/// as on a new phone.
class NotificationsOffCard extends ConsumerWidget {
  const NotificationsOffCard({this.onDeclined, super.key});

  /// Null if it cannot be put away.
  final VoidCallback? onDeclined;

  @override
  Widget build(BuildContext context, WidgetRef ref) => AppMessageCard(
    title: MarkingStrings.offTitle,
    message: MarkingStrings.offMessage,
    actions: [
      AppButton(
        label: MarkingStrings.turnOn,
        variant: AppButtonVariant.tonal,
        onPressed: () => requestNotifications(context, ref),
      ),
      if (onDeclined case final onDeclined?)
        AppButton(
          label: MarkingStrings.notNow,
          variant: AppButtonVariant.text,
          onPressed: onDeclined,
        ),
    ],
  );
}
