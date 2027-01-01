import 'package:material_ui/material_ui.dart';

/// Gaps and padding, on a 4-point grid. [xxs] is half a step, for tiny parts.
abstract final class AppSpacing {
  static const double xxs = 2;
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

  /// Icons of icon buttons, as Material sizes them.
  static const double actionIcon = 24;

  /// Icons inside small labels.
  static const double smallIcon = 14;

  /// Longer menus scroll.
  static const double menuMaxHeight = 320;

  static const double minTouchTarget = 48;

  /// A small button on a picture, with its edge. More than that can be tapped.
  static const double badge = 32;

  /// Round icons for meals and providers.
  static const double avatar = 40;

  /// The user's picture, where they change it.
  static const double largeAvatar = 112;

  /// Bold outlines, and the lines of spinners.
  static const double stroke = 2;

  /// The outline of today in the calendar.
  static const double todayStroke = 1.5;

  /// A meal in the calendar.
  static const double markDot = 10;

  /// In the place of a meal that was not due.
  static const double emptyDot = 3;

  /// A meal in the week view.
  static const double markIcon = 32;

  /// Height of main buttons, above [minTouchTarget].
  static const double control = 52;

  /// Below this, illustrations scroll instead of shrinking.
  static const double illustrationMinHeight = 200;

  /// The user's picture and name, in the middle of a page.
  static const double profileMaxWidth = 240;

  /// Keeps pages readable on tablets and in landscape.
  static const double contentMaxWidth = 480;
}
