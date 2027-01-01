import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Shows that a tile opens a page, or something [outside] the app. As large as an
/// icon button, so that it lines up with those of other tiles.
class TileChevron extends StatelessWidget {
  const TileChevron({this.outside = false, super.key});

  final bool outside;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: AppSizes.minTouchTarget,
    child: outside
        ? const Icon(AppIcons.opensOutside, size: AppSizes.icon)
        : const Icon(AppIcons.next),
  );
}
