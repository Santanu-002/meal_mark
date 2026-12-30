import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/theme/app_tokens.dart';

/// Groups related content on its own surface. For an item of a list, use
/// `AppCardTile`.
class AppCard extends StatelessWidget {
  const AppCard({
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.md),
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(padding: padding, child: child),
  );
}
