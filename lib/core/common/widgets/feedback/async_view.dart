import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/feedback/error_message.dart';
import 'package:meal_mark/core/common/widgets/feedback/list_skeleton.dart';
import 'package:meal_mark/core/error/app_failure.dart';

/// Shows the loading, error or data state of any [AsyncValue].
class AsyncView<T> extends StatelessWidget {
  const AsyncView({
    required this.value,
    required this.onRetry,
    required this.builder,
    this.loading = const ListSkeleton(),
    super.key,
  });

  final AsyncValue<T> value;
  final VoidCallback onRetry;
  final Widget Function(T data) builder;

  /// Shows until there is data, in the shape of what will replace it.
  final Widget loading;

  @override
  Widget build(BuildContext context) => switch (value) {
    AsyncValue(hasValue: true, :final value) => builder(value as T),
    AsyncValue(isLoading: true) => loading,
    AsyncValue(:final error) => ErrorMessage(
      message: AppFailure.fromException(error!).message,
      onAction: onRetry,
    ),
  };
}
