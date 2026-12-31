import 'dart:async';

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/gestures.dart' show kMinFlingVelocity;
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/home/presentation/widgets/banner_page_dots.dart';

/// Shows [banners] one at a time, in the same place. If there is more than one,
/// it slides on to the next every few seconds. The first one follows the last,
/// so that it never runs back.
class BannerCarousel extends StatefulWidget {
  const BannerCarousel(this.banners, {super.key});

  /// Not empty. Two of the same type need different keys.
  final List<Widget> banners;

  @override
  State<BannerCarousel> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<BannerCarousel>
    with SingleTickerProviderStateMixin {
  static const _autoAdvance = Duration(seconds: 5);
  static const _slideDuration = Duration(milliseconds: 350);

  /// Counts on past the last banner, which is where the first one comes again.
  late final _page = AnimationController.unbounded(vsync: this);
  Timer? _timer;

  int get _count => widget.banners.length;

  int get _current => _page.value.round() % _count;

  /// What makes it the same banner in another build.
  Object _idOf(Widget banner) => (banner.runtimeType, banner.key);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _restartTimer();
  }

  @override
  void didUpdateWidget(BannerCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    final old = oldWidget.banners.map(_idOf).toList();
    final ids = widget.banners.map(_idOf).toList();
    // The page around it was built again, with the same ones.
    if (listEquals(old, ids)) return;

    // Stays at the same one, or shows the next if that was closed.
    final oldIndex = _page.value.round() % old.length;
    final index = ids.indexOf(old[oldIndex]);
    _page.value = (index < 0 ? oldIndex % _count : index).toDouble();
    _restartTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _page.dispose();
    super.dispose();
  }

  void _restartTimer() {
    _timer?.cancel();
    if (_count <= 1 || context.hasNoAnimations) return;
    _timer = Timer.periodic(
      _autoAdvance,
      (_) => _slideTo(_page.value.round() + 1),
    );
  }

  void _slideTo(int page) {
    if (context.hasNoAnimations) {
      _page.value = page.toDouble();
    } else {
      _page.animateTo(
        page.toDouble(),
        duration: _slideDuration,
        curve: Curves.easeInOut,
      );
    }
  }

  void _select(int index) {
    _slideTo((_page.value + _distanceTo(index)).round());
    _restartTimer();
  }

  /// How many pages the banner at [index] is to the right, or to the left if
  /// that is closer.
  double _distanceTo(int index) {
    final distance = (index - _page.value) % _count;
    return distance > _count / 2 ? distance - _count : distance;
  }

  void _startDrag(DragStartDetails _) {
    _timer?.cancel();
    _page.stop();
  }

  void _drag(DragUpdateDetails details) =>
      _page.value -= details.primaryDelta! / context.size!.width;

  void _endDrag(DragEndDetails details) {
    final velocity = details.primaryVelocity!;
    final isFling = velocity.abs() > kMinFlingVelocity;
    // A fling goes on to the next page, even if it was short.
    _slideTo((_page.value - (isFling ? velocity.sign / 2 : 0)).round());
    _restartTimer();
  }

  @override
  Widget build(BuildContext context) {
    final banners = widget.banners;
    if (banners.length == 1) return banners.first;

    return AnimatedBuilder(
      animation: _page,
      builder: (context, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.xs,
        children: [
          GestureDetector(
            onHorizontalDragStart: _startDrag,
            onHorizontalDragUpdate: _drag,
            onHorizontalDragEnd: _endDrag,
            child: ClipRect(
              // All as high as the highest, so that the page below stays still.
              child: IntrinsicHeight(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    for (final (index, banner) in banners.indexed)
                      FractionalTranslation(
                        key: ValueKey(_idOf(banner)),
                        translation: Offset(_distanceTo(index), 0),
                        child: ExcludeFocus(
                          excluding: index != _current,
                          child: ExcludeSemantics(
                            excluding: index != _current,
                            child: banner,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          BannerPageDots(
            count: banners.length,
            current: _current,
            onSelect: _select,
          ),
        ],
      ),
    );
  }
}
