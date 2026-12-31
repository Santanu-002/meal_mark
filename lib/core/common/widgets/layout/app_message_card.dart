import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/layout/app_card.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Asks or tells the user something, with [actions] below it.
class AppMessageCard extends StatelessWidget {
  const AppMessageCard({
    required this.title,
    required this.message,
    required this.actions,
    super.key,
  });

  final String title;
  final String message;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Text(title, style: context.textTheme.titleMedium),
        Text(message),
        ...actions,
      ],
    ),
  );
}
