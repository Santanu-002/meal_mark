import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/common/widgets/layout/app_card.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// One of a few large answers to a question, with an explanation.
class AppOptionTile extends StatelessWidget {
  const AppOptionTile({
    required this.title,
    required this.message,
    required this.isSelected,
    required this.onSelected,
    super.key,
  });

  final String title;
  final String message;
  final bool isSelected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Semantics(
      inMutuallyExclusiveGroup: true,
      selected: isSelected,
      child: AppCard(
        padding: EdgeInsets.zero,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          leading: Icon(
            isSelected ? AppIcons.selected : AppIcons.unselected,
            color: isSelected ? context.colorScheme.primary : null,
          ),
          title: Text(title),
          subtitle: Text(message),
          onTap: AppHaptic.selection.on(onSelected),
        ),
      ),
    ),
  );
}
