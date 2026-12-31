import 'dart:math';

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

/// Stays as tall as [child] has been, so that what is below does not move when
/// it gets shorter or loads again.
class KeepHeight extends SingleChildRenderObjectWidget {
  const KeepHeight({required Widget super.child, this.layout, super.key});

  /// What [child] shows now, if it has several layouts. The height of each is
  /// remembered on its own.
  final Object? layout;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderKeepHeight(layout);

  @override
  void updateRenderObject(
    BuildContext context,
    covariant RenderObject renderObject,
  ) => (renderObject as _RenderKeepHeight).layoutKey = layout;
}

class _RenderKeepHeight extends RenderProxyBox {
  _RenderKeepHeight(this._layoutKey);

  Object? _layoutKey;
  set layoutKey(Object? value) {
    if (value == _layoutKey) return;
    _layoutKey = value;
    markNeedsLayout();
  }

  double _width = 0;
  final _tallest = <Object?, double>{};

  @override
  void performLayout() {
    // Another width wraps differently, such as after turning the phone.
    if (constraints.maxWidth != _width) _tallest.clear();
    _width = constraints.maxWidth;

    final minHeight = _tallest[_layoutKey] ?? 0;
    child!.layout(
      constraints.enforce(BoxConstraints(minHeight: minHeight)),
      parentUsesSize: true,
    );
    size = child!.size;
    _tallest[_layoutKey] = max(minHeight, size.height);
  }
}
