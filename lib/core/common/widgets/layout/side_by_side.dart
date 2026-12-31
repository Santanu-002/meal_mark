import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Two inputs of the same width in one row, or under each other if the text
/// would not fit.
class SideBySide extends StatelessWidget {
  const SideBySide({required this.first, required this.second, super.key});

  final Widget first;
  final Widget second;

  /// Below this, for normal text, they go under each other.
  static const _minWidth = 256.0;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) =>
        constraints.maxWidth < context.textScaler.scale(_minWidth)
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.sm,
            children: [first, second],
          )
        : Row(
            // An error under one leaves the other in place.
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.sm,
            children: [
              Expanded(child: first),
              Expanded(child: second),
            ],
          ),
  );
}
