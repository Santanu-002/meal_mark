import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/common/widgets/layout/app_dialog.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';

/// Asks before something that is hard to undo. Returns whether to go ahead.
/// Leave out [message] if the [title] says it all.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String confirmLabel,
  String? message,
}) async {
  final isConfirmed = await showAppDialog<bool>(
    context,
    ConfirmDialog(title: title, message: message, confirmLabel: confirmLabel),
  );
  return isConfirmed ?? false;
}

/// Asks before something that is hard to undo. Open it with
/// [showConfirmDialog].
class ConfirmDialog extends StatelessWidget {
  const ConfirmDialog({
    required this.title,
    required this.message,
    required this.confirmLabel,
    super.key,
  });

  final String title;
  final String? message;
  final String confirmLabel;

  @override
  Widget build(BuildContext context) => AppDialog(
    title: title,
    content: switch (message) {
      final message? => Text(message),
      null => null,
    },
    confirmLabel: confirmLabel,
    confirmHaptic: AppHaptic.warning,
    onConfirm: () => context.navigator.pop(true),
  );
}
