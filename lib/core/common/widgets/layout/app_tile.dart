import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// A row to tap, in an `AppTileGroup`. For one on its own card, use
/// `AppCardTile`.
class AppTile extends StatelessWidget {
  const AppTile({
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
  Widget build(BuildContext context) => ListTile(
    leading: leading,
    title: Text(title),
    subtitle: subtitle,
    trailing: trailing ?? const _Chevron(),
    onTap: AppHaptic.tap.on(onTap),
  );
}

/// As large as an icon button, so that it lines up with those of other tiles.
class _Chevron extends StatelessWidget {
  const _Chevron();

  @override
  Widget build(BuildContext context) => const SizedBox.square(
    dimension: AppSizes.minTouchTarget,
    child: Icon(Icons.chevron_right_rounded),
  );
}
