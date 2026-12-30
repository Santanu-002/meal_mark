import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Material's text sizes in Figtree, with bolder headings and field labels,
/// and larger button labels. `AppTheme` adds the colors.
///
/// The font files are in `assets/google_fonts`, so text works offline. A new
/// weight needs its file there.
abstract final class AppTextTheme {
  static const _heading = TextStyle(
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
    height: 1.1,
  );

  static final textTheme = GoogleFonts.figtreeTextTheme(
    Typography.englishLike2021.merge(
      const TextTheme(
        displayLarge: _heading,
        displayMedium: _heading,
        displaySmall: _heading,
        headlineLarge: _heading,
        headlineMedium: _heading,
        headlineSmall: _heading,
        titleLarge: _heading,
        // Field labels, bold enough to stand apart from what is typed below.
        titleSmall: TextStyle(fontWeight: FontWeight.w600, letterSpacing: 0),
        // Figtree needs none of Material's extra spacing.
        bodyLarge: TextStyle(letterSpacing: 0),
        bodyMedium: TextStyle(letterSpacing: 0),
        // Button labels.
        labelLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: 0,
        ),
      ),
    ),
  );

  /// Lighter than the headings on the page.
  static final appBarTitle = GoogleFonts.figtree(
    textStyle: textTheme.titleLarge,
    fontWeight: FontWeight.w600,
  );
}
