import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Page indicator dots below a swipeable banner carousel.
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
      spacing: AppSpacing.xs,
      children: [
        for (var i = 0; i < count; i++)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: AppHaptic.tap.on(() => onSelect(i)),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xs),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: i == current ? AppSpacing.md : AppSpacing.sm,
                height: AppSpacing.sm,
                decoration: BoxDecoration(
                  color: i == current ? scheme.primary : scheme.outlineVariant,
                  borderRadius: AppRadius.sm,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
