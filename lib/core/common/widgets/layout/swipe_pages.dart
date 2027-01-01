import 'package:flutter/foundation.dart' show setEquals;
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/layout/page_swiper.dart';

/// Pages side by side without an end, each built when it comes into view. As
/// high as the highest that shows.
class SwipePages extends StatefulWidget {
  const SwipePages({
    required this.position,
    required this.onSwiped,
    required this.builder,
    super.key,
  });

  /// See [PageSwiper.position].
  final AnimationController position;
  final ValueChanged<int> onSwiped;

  /// Each page needs a key, to stay the same when its number changes.
  final Widget Function(int page) builder;

  @override
  State<SwipePages> createState() => _SwipePagesState();
}

class _SwipePagesState extends State<SwipePages> {
  /// Kept, so that nothing is built again while they slide.
  late Map<int, Widget> _pages = _build();

  @override
  void initState() {
    super.initState();
    widget.position.addListener(_onMoved);
  }

  @override
  void didUpdateWidget(SwipePages oldWidget) {
    super.didUpdateWidget(oldWidget);
    _pages = _build();
  }

  @override
  void dispose() {
    widget.position.removeListener(_onMoved);
    super.dispose();
  }

  Set<int> get _inView {
    final position = widget.position.value;
    return {position.floor(), position.ceil()};
  }

  Map<int, Widget> _build([Map<int, Widget> built = const {}]) => {
    for (final page in _inView) page: built[page] ?? widget.builder(page),
  };

  void _onMoved() {
    if (setEquals(_inView, _pages.keys.toSet())) return;
    setState(() => _pages = _build(_pages));
  }

  @override
  Widget build(BuildContext context) => PageSwiper(
    position: widget.position,
    onSwiped: widget.onSwiped,
    child: ClipRect(
      child: Stack(
        children: [
          for (final MapEntry(key: number, value: page) in _pages.entries)
            AnimatedBuilder(
              key: page.key,
              animation: widget.position,
              builder: (context, child) => FractionalTranslation(
                translation: Offset(number - widget.position.value, 0),
                child: child,
              ),
              child: RepaintBoundary(child: page),
            ),
        ],
      ),
    ),
  );
}
