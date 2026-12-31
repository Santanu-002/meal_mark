import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Says below [child] why an action in [provider] failed, until the next try.
/// For sheets, as they cover the snack bar.
class ErrorBelow extends ConsumerStatefulWidget {
  const ErrorBelow({required this.provider, required this.child, super.key});

  final ProviderListenable<AsyncValue<void>> provider;
  final Widget child;

  @override
  ConsumerState<ErrorBelow> createState() => _ErrorBelowState();
}

class _ErrorBelowState extends ConsumerState<ErrorBelow> {
  /// Not one from before this was here.
  String? _message;

  void _update(AsyncValue<void> action) {
    final message = switch (action) {
      AsyncError(:final error) => AppFailure.fromException(error).message,
      _ => null,
    };
    if (message != null) AppHaptic.error.play();
    setState(() => _message = message);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(widget.provider, (_, action) => _update(action));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.sm,
      children: [
        widget.child,
        if (_message case final message?)
          Semantics(
            liveRegion: true,
            child: Text(
              message,
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colors.errorMessage.text,
              ),
            ),
          ),
      ],
    );
  }
}
