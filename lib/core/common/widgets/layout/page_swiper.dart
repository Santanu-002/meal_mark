import 'package:flutter/gestures.dart' show kMinFlingVelocity;
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';

/// Moves [position] from page to page with the finger: 1.5 is halfway between
/// pages 1 and 2. What shows the pages is up to [child], which is as wide as one.
class PageSwiper extends StatelessWidget {
  const PageSwiper({
    required this.position,
    required this.onSwiped,
    required this.child,
    this.onStarted,
    super.key,
  });

  /// Unbounded.
  final AnimationController position;

  /// Gets the page to slide to, now that the finger has let go.
  final ValueChanged<int> onSwiped;
  final VoidCallback? onStarted;
  final Widget child;

  @override
  Widget build(BuildContext context) => GestureDetector(
    // Also where a page is empty.
    behavior: HitTestBehavior.opaque,
    onHorizontalDragStart: (_) {
      position.stop();
      onStarted?.call();
    },
    onHorizontalDragUpdate: (details) =>
        position.value -= details.primaryDelta! / context.size!.width,
    onHorizontalDragEnd: (details) {
      final velocity = details.primaryVelocity!;
      final isFling = velocity.abs() > kMinFlingVelocity;
      // A fling goes on to the next page, even if it was short.
      onSwiped((position.value - (isFling ? velocity.sign / 2 : 0)).round());
    },
    child: child,
  );
}

extension PageSliding on AnimationController {
  static const _duration = Duration(milliseconds: 350);

  void slideTo(int page, BuildContext context) {
    if (context.hasNoAnimations) {
      value = page.toDouble();
    } else {
      animateTo(
        page.toDouble(),
        duration: _duration,
        curve: Curves.easeOutCubic,
      );
    }
  }
}
