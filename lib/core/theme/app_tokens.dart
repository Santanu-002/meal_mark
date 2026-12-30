import 'package:material_ui/material_ui.dart';

/// Gaps and padding, on a 4-point grid.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

/// Corner radii: [sm] for small elements, [md] for controls, [lg] for cards.
abstract final class AppRadius {
  static const sm = BorderRadius.all(Radius.circular(8));
  static const md = BorderRadius.all(Radius.circular(12));
  static const lg = BorderRadius.all(Radius.circular(20));
}

abstract final class AppSizes {
  /// Icons and spinners inside controls.
  static const double icon = 20;

  /// Height of main buttons, above the 48-point minimum touch target.
  static const double control = 52;

  /// Below this, illustrations scroll instead of shrinking.
  static const double illustrationMinHeight = 200;

  /// Keeps pages readable on tablets and in landscape.
  static const double contentMaxWidth = 480;
}
