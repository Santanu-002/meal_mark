import 'dart:math';

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

/// Stays as tall as [child] has been, so that a page does not jump when its
/// last part gets shorter or loads again.
class KeepHeight extends SingleChildRenderObjectWidget {
  const KeepHeight({required Widget super.child, super.key});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderKeepHeight();
}

class _RenderKeepHeight extends RenderProxyBox {
  double _width = 0;
  double _tallest = 0;

  @override
  void performLayout() {
    // Another width wraps differently, such as after turning the phone.
    if (constraints.maxWidth != _width) _tallest = 0;
    _width = constraints.maxWidth;

    child!.layout(
      constraints.enforce(BoxConstraints(minHeight: _tallest)),
      parentUsesSize: true,
    );
    size = child!.size;
    _tallest = max(_tallest, size.height);
  }
}
