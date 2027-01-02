import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/feedback/async_view.dart';
import 'package:meal_mark/core/common/widgets/layout/app_scaffold.dart';

/// A page of which [builder] makes everything, with its own [AppScaffold], once
/// there is data. Until then it shows a plain one.
class AsyncPage<T> extends StatelessWidget {
  const AsyncPage({
    required this.value,
    required this.onRetry,
    required this.builder,
    this.title = '',
    super.key,
  });

  final AsyncValue<T> value;
  final VoidCallback onRetry;
  final Widget Function(T data) builder;
  final String title;

  @override
  Widget build(BuildContext context) => switch (value) {
    AsyncValue(hasValue: true, :final value) => builder(value as T),
    _ => AppScaffold(
      title: title,
      body: AsyncView(
        value: value,
        onRetry: onRetry,
        builder: (_) => const SizedBox.shrink(),
      ),
    ),
  };
}
