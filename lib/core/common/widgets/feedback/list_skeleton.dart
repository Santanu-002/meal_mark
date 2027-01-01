import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/feedback/app_skeleton.dart';
import 'package:meal_mark/core/common/widgets/layout/app_card_tile.dart';
import 'package:meal_mark/core/common/widgets/layout/round_icon.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// A list of `AppCardTile`s that is still loading.
class ListSkeleton extends StatelessWidget {
  const ListSkeleton({
    this.count = 3,
    this.padding = EdgeInsets.zero,
    super.key,
  });

  final int count;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => AppSkeleton(
    child: Padding(
      padding: padding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.sm,
        children: [
          for (var index = 0; index < count; index++)
            const AppCardTile(
              leading: RoundIcon(AppIcons.dot),
              // Never shown. Its length sets the width of the shimmer.
              title: 'A short title',
              subtitle: Text('A longer line below it'),
              onTap: null,
            ),
        ],
      ),
    ),
  );
}
