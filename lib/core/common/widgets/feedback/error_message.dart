import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/buttons/app_button.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Fills in for content that could not be loaded, with one thing to do about it.
class ErrorMessage extends StatelessWidget {
  const ErrorMessage({
    required this.message,
    required this.onAction,
    this.actionLabel = AppStrings.tryAgain,
    super.key,
  });

  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.md,
        children: [
          Text(message, textAlign: TextAlign.center),
          AppButton(
            label: actionLabel,
            variant: AppButtonVariant.tonal,
            onPressed: onAction,
          ),
        ],
      ),
    ),
  );
}
