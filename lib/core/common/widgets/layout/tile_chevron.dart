import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// As large as an icon button, so that it lines up with those of other tiles.
class TileChevron extends StatelessWidget {
  const TileChevron({super.key});

  @override
  Widget build(BuildContext context) => const SizedBox.square(
    dimension: AppSizes.minTouchTarget,
    child: Icon(AppIcons.next),
  );
}
