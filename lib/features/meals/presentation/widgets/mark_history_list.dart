import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_history_item.dart';

/// Every change to a mark, newest first.
class MarkHistoryList extends StatelessWidget {
  const MarkHistoryList(this.history, {super.key});

  final List<MarkChange> history;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: AppSpacing.md,
    children: [
      Text(MealsStrings.history, style: context.textTheme.titleSmall),
      for (final (index, change) in history.indexed)
        MarkHistoryItem(
          change,
          previous: history.elementAtOrNull(index + 1),
          key: ValueKey(change.id),
        ),
    ],
  );
}
