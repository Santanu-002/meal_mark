import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// The buttons that end a page or sheet. The main one fills the space that the
/// other, such as Back or Remove, leaves. Very large text puts it on top instead.
class AppButtonRow extends StatelessWidget {
  const AppButtonRow({required this.primary, this.secondary, super.key});

  /// Above this, two buttons no longer fit side by side on a small phone.
  static const _maxTextScale = 1.6;

  final Widget primary;
  final Widget? secondary;

  @override
  Widget build(BuildContext context) =>
      context.textScaler.scale(1) > _maxTextScale
      ? Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.sm,
          children: [primary, ?secondary],
        )
      : Row(
          spacing: AppSpacing.sm,
          children: [
            ?secondary,
            Expanded(child: primary),
          ],
        );
}
