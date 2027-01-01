import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_status.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// An amount, or a balance in words, with what it is for.
class AmountRow extends StatelessWidget {
  const AmountRow({
    required this.label,
    required this.amount,
    this.detail,
    this.status,
    super.key,
  });

  final String label;
  final String? detail;
  final String amount;

  /// Colors the amount.
  final AppStatus? status;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    // The amount goes below its label if the text is too large for both.
    child: Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppSpacing.sm,
      children: [
        Text([label, ?detail].join('\n')),
        Text(
          amount,
          style: context.textTheme.titleMedium?.copyWith(
            color: status?.colorsOf(context.colors).text,
          ),
        ),
      ],
    ),
  );
}
