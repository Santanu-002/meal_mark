import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/app/router/routes/app_route.dart';
import 'package:meal_mark/core/common/widgets/common_widgets.dart';

/// Opens a page of the settings.
class SettingsTile extends StatelessWidget {
  const SettingsTile({
    required this.icon,
    required this.label,
    required this.route,
    this.subtitle,
    super.key,
  });

  final IconData icon;
  final String label;
  final AppRoute route;
  final Widget? subtitle;

  @override
  Widget build(BuildContext context) => AppTile(
    leading: Icon(icon),
    title: label,
    subtitle: subtitle,
    onTap: () => context.pushNamed(route.name),
  );
}
