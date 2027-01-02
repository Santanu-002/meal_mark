import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';

/// Asks for permission to notify. If the user refuses, or did so before, it
/// offers the phone's settings. Returns whether the app has permission now.
Future<bool> requestNotifications(BuildContext context, WidgetRef ref) async {
  // Keeps it until the user has answered, as no widget may be watching it.
  final use = ref.listenManual(notificationPermissionProvider, (_, _) {});
  try {
    final permission = ref.read(notificationPermissionProvider.notifier);
    if (await permission.request()) return true;
    if (!context.mounted) return false;

    final opensSettings = await showConfirmDialog(
      context,
      title: MarkingStrings.allowTitle,
      message: MarkingStrings.allowMessage,
      confirmLabel: MarkingStrings.openSettings,
    );
    return opensSettings && await permission.requestInSettings();
  } finally {
    use.close();
  }
}
