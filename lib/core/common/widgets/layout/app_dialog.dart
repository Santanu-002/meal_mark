import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/common/widgets/buttons/app_button.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';

/// Opens an [AppDialog] over the screen. Returns what it closes with, if
/// anything.
Future<T?> showAppDialog<T>(BuildContext context, Widget dialog) =>
    showDialog<T>(context: context, builder: (_) => dialog);

/// The layout of every dialog: one short question, with Cancel and one other
/// button. Cancel closes it with nothing. For anything longer, use `AppSheet`.
class AppDialog extends StatelessWidget {
  const AppDialog({
    required this.title,
    required this.confirmLabel,
    required this.onConfirm,
    this.content,
    this.confirmHaptic = AppHaptic.tap,
    super.key,
  });

  final String title;

  /// Null if the [title] says it all.
  final Widget? content;
  final String confirmLabel;

  /// Has to close the dialog itself.
  final VoidCallback onConfirm;
  final AppHaptic confirmHaptic;

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(title),
    content: content,
    // With large text on a small phone.
    scrollable: true,
    actions: [
      AppButton(
        label: AppStrings.cancel,
        variant: AppButtonVariant.text,
        onPressed: () => context.navigator.pop(),
      ),
      AppButton(
        label: confirmLabel,
        haptic: confirmHaptic,
        variant: AppButtonVariant.text,
        onPressed: onConfirm,
      ),
    ],
  );
}
