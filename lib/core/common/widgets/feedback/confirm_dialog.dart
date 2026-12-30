import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/common/widgets/buttons/app_button.dart';
import 'package:meal_mark/core/constants/app_strings.dart';

/// Asks before something that is hard to undo. Returns whether to go ahead.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
}) async {
  final isConfirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        AppButton(
          label: AppStrings.cancel,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.pop(context, false),
        ),
        AppButton(
          label: confirmLabel,
          haptic: AppHaptic.warning,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.pop(context, true),
        ),
      ],
    ),
  );
  return isConfirmed ?? false;
}
