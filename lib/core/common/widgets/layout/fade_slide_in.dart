import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Fades [child] in while it rises into place, starting after [delay].
class FadeSlideIn extends StatelessWidget {
  const FadeSlideIn({required this.delay, required this.child, super.key});

  static const _duration = Duration(milliseconds: 700);

  final Duration delay;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final total = delay + _duration;
    final isStill = context.hasNoAnimations;

    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: isStill ? Duration.zero : total,
      curve: Interval(
        delay.inMilliseconds / total.inMilliseconds,
        1,
        curve: Curves.easeOutCubic,
      ),
      builder: (_, progress, child) => Opacity(
        opacity: progress,
        // Screen readers need not wait.
        alwaysIncludeSemantics: true,
        child: Transform.translate(
          offset: Offset(0, AppSpacing.lg * (1 - progress)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}
