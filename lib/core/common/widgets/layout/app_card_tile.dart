import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/layout/app_card.dart';
import 'package:meal_mark/core/common/widgets/layout/app_tile.dart';

/// An item of a list, on its own card. Tapping it opens the item.
class AppCardTile extends StatelessWidget {
  const AppCardTile({
    required this.title,
    required this.onTap,
    this.leading,
    this.subtitle,
    this.trailing,
    super.key,
  });

  final String title;
  final VoidCallback? onTap;
  final Widget? leading;
  final Widget? subtitle;

  /// An arrow, unless there is something else to show.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: EdgeInsets.zero,
    child: AppTile(
      title: title,
      leading: leading,
      subtitle: subtitle,
      trailing: trailing,
      onTap: onTap,
    ),
  );
}
