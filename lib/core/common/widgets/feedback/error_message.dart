import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/buttons/app_button.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Fills in for content that could not be loaded.
class ErrorMessage extends StatelessWidget {
  const ErrorMessage({required this.message, required this.onRetry, super.key});

  final String message;
  final VoidCallback onRetry;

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
            label: AppStrings.tryAgain,
            variant: AppButtonVariant.tonal,
            onPressed: onRetry,
          ),
        ],
      ),
    ),
  );
}
