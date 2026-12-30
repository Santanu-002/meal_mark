import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';

/// Save, and a remove button that asks first. Both close the sheet.
class EditSheetActions extends StatelessWidget {
  const EditSheetActions({
    required this.onSave,
    required this.onRemove,
    required this.removeLabel,
    required this.removeMessage,
    super.key,
  });

  /// Returns whether it was saved.
  final bool Function() onSave;

  /// Null for something new.
  final VoidCallback? onRemove;
  final String removeLabel;
  final String removeMessage;

  Future<void> _confirmRemove(BuildContext context) async {
    final navigator = Navigator.of(context);
    final isConfirmed = await showConfirmDialog(
      context,
      title: removeLabel,
      message: removeMessage,
      confirmLabel: MealsStrings.remove,
    );
    if (!isConfirmed) return;
    onRemove!();
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.sm,
    children: [
      AppButton(
        label: MealsStrings.save,
        onPressed: () {
          if (onSave()) Navigator.pop(context);
        },
      ),
      if (onRemove != null)
        AppButton(
          label: removeLabel,
          variant: AppButtonVariant.text,
          onPressed: () => _confirmRemove(context),
        ),
    ],
  );
}
