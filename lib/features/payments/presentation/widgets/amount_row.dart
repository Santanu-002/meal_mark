import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// An amount, or a balance in words, with what it is for.
class AmountRow extends StatelessWidget {
  const AmountRow({
    required this.label,
    required this.amount,
    this.detail,
    super.key,
  });

  final String label;
  final String? detail;
  final String amount;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Row(
      spacing: AppSpacing.sm,
      children: [
        Expanded(child: Text([label, ?detail].join('\n'))),
        Text(amount, style: context.textTheme.titleMedium),
      ],
    ),
  );
}
