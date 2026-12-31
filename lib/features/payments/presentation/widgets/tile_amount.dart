import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// The amount at the end of a list item.
class TileAmount extends StatelessWidget {
  const TileAmount(this.amount, {super.key});

  final String amount;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(right: AppSpacing.sm),
    child: Text(amount, style: context.textTheme.titleMedium),
  );
}
