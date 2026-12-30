import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Material's text sizes in Inter, with the app's own headlines and button
/// labels. Colors come from the theme.
///
/// The font files are in `assets/google_fonts`, so text works offline. A new
/// weight or font needs its file there.
abstract final class AppTextTheme {
  static const _headline = TextStyle(
    fontWeight: FontWeight.w800,
    letterSpacing: -1.5,
    height: 1.05,
  );

  static final inter = GoogleFonts.interTextTheme(
    Typography.englishLike2021.merge(
      const TextTheme(
        displayMedium: _headline,
        displaySmall: _headline,
        // Inter needs none of Material's extra spacing.
        bodyLarge: TextStyle(letterSpacing: 0),
        bodyMedium: TextStyle(letterSpacing: 0),
        // Button labels.
        labelLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
  );
}
