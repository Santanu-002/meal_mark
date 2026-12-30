import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';

/// An item of a list, on its own card. Tapping it opens the item.
class AppCardTile extends StatelessWidget {
  const AppCardTile({
    required this.title,
    required this.onTap,
    this.leading,
    this.subtitle,
    this.trailing = const Icon(Icons.chevron_right_rounded),
    super.key,
  });

  final String title;
  final VoidCallback? onTap;
  final Widget? leading;
  final Widget? subtitle;
  final Widget trailing;

  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      leading: leading,
      title: Text(title),
      subtitle: subtitle,
      trailing: trailing,
      onTap: AppHaptic.tap.on(onTap),
    ),
  );
}
