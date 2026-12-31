import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/layout/app_card.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Rows that belong together, such as `AppTile`s, on one card below a [title].
class AppTileGroup extends StatelessWidget {
  const AppTileGroup({required this.title, required this.tiles, super.key});

  final String title;
  final List<Widget> tiles;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.sm,
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: Semantics(
          header: true,
          child: Text(
            title,
            style: context.textTheme.titleSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
      AppCard(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            for (final (index, tile) in tiles.indexed) ...[
              if (index > 0) const _Line(),
              tile,
            ],
          ],
        ),
      ),
    ],
  );
}

/// Starts where the titles do, after the icons.
class _Line extends StatelessWidget {
  const _Line();

  @override
  Widget build(BuildContext context) => const Divider(
    height: 1,
    indent: AppSpacing.md + AppSizes.actionIcon + AppSpacing.sm,
  );
}
