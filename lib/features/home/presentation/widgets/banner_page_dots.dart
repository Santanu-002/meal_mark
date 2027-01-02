import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/home/constants/home_strings.dart';

/// Says which of the banners above shows, and goes to the others.
class BannerPageDots extends StatelessWidget {
  const BannerPageDots({
    required this.count,
    required this.current,
    required this.onSelect,
    super.key,
  });

  final int count;
  final int current;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          Semantics(
            button: true,
            selected: i == current,
            label: HomeStrings.bannerOf(i + 1, count),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: AppHaptic.tap.on(() => onSelect(i)),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: AnimatedContainer(
                  duration: kThemeAnimationDuration,
                  width: i == current ? AppSpacing.md : AppSpacing.sm,
                  height: AppSpacing.sm,
                  decoration: BoxDecoration(
                    color: i == current
                        ? scheme.primary
                        : scheme.outlineVariant,
                    borderRadius: AppRadius.sm,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
