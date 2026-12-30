import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/buttons/app_button.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Shows the loading, error or data state of any [AsyncValue].
class AsyncView<T> extends StatelessWidget {
  const AsyncView({
    required this.value,
    required this.onRetry,
    required this.builder,
    super.key,
  });

  final AsyncValue<T> value;
  final VoidCallback onRetry;
  final Widget Function(T data) builder;

  @override
  Widget build(BuildContext context) => switch (value) {
    AsyncValue(hasValue: true, :final value) => builder(value as T),
    AsyncValue(isLoading: true) => const Center(
      child: CircularProgressIndicator(),
    ),
    AsyncValue(:final error) => _ErrorMessage(
      message: AppFailure.fromException(error!).message,
      onRetry: onRetry,
    ),
  };
}

class _ErrorMessage extends StatelessWidget {
  const _ErrorMessage({required this.message, required this.onRetry});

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
