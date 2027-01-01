import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// The amount at the end of a list item, as far from its edge as what is at the
/// start. It shrinks rather than taking the room of the title.
class TileAmount extends StatelessWidget {
  const TileAmount(this.amount, {this.style, super.key});

  final String amount;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(right: AppSpacing.sm),
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: context.width * 0.3),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(amount, style: style ?? context.textTheme.titleMedium),
      ),
    ),
  );
}
