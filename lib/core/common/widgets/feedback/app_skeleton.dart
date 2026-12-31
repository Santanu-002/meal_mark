import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';

export 'package:skeletonizer/skeletonizer.dart' show Bone, Skeleton;

/// Shimmers in the shape of [child] while its content loads.
///
/// Saved data loads in an instant, and a shimmer that is gone at once would
/// only flicker. So it stays invisible at first.
class AppSkeleton extends StatefulWidget {
  /// Every text, icon and picture in [child] shimmers.
  const AppSkeleton({required this.child, super.key}) : _isPartial = false;

  /// Only each [Bone] in [child] shimmers. The rest shows as it is.
  const AppSkeleton.partial({required this.child, super.key})
    : _isPartial = true;

  final Widget child;
  final bool _isPartial;

  static const delay = Duration(milliseconds: 150);

  @override
  State<AppSkeleton> createState() => _AppSkeletonState();
}

class _AppSkeletonState extends State<AppSkeleton> {
  late final Timer _timer;
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(AppSkeleton.delay, () => setState(() => _isVisible = true));
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  PaintingEffect _effectOf(BuildContext context) {
    final colors = context.colors;
    if (!_isVisible) return const SolidColorEffect(color: Colors.transparent);
    return MediaQuery.disableAnimationsOf(context)
        ? SolidColorEffect(color: colors.line)
        : ShimmerEffect(baseColor: colors.line, highlightColor: colors.paper);
  }

  @override
  Widget build(BuildContext context) {
    final effect = _effectOf(context);
    final child = ExcludeSemantics(child: widget.child);

    return Semantics(
      label: AppStrings.loading,
      child: widget._isPartial
          ? Skeletonizer.zone(effect: effect, child: child)
          : Skeletonizer(
              effect: effect,
              containersColor: _isVisible ? null : Colors.transparent,
              child: child,
            ),
    );
  }
}
