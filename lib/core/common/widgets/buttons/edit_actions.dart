import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/buttons/app_button.dart';
import 'package:meal_mark/core/common/widgets/buttons/app_button_row.dart';
import 'package:meal_mark/core/common/widgets/feedback/confirm_dialog.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';

/// Save, and a remove button that asks first. Both close the page or sheet.
class EditActions extends StatelessWidget {
  const EditActions({
    required this.onSave,
    required this.onRemove,
    required this.removeTitle,
    required this.removeMessage,
    super.key,
  });

  /// Returns whether it was saved.
  final bool Function() onSave;

  /// Null for something new.
  final VoidCallback? onRemove;
  final String removeTitle;
  final String removeMessage;

  Future<void> _confirmRemove(BuildContext context) async {
    final navigator = context.navigator;
    final isConfirmed = await showConfirmDialog(
      context,
      title: removeTitle,
      message: removeMessage,
      confirmLabel: AppStrings.remove,
    );
    if (!isConfirmed) return;
    onRemove!();
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) => AppButtonRow(
    secondary: onRemove == null
        ? null
        : AppButton(
            label: AppStrings.remove,
            variant: AppButtonVariant.errorTonal,
            onPressed: () => _confirmRemove(context),
          ),
    primary: AppButton(
      label: AppStrings.save,
      onPressed: () {
        if (onSave()) context.navigator.pop();
      },
    ),
  );
}
