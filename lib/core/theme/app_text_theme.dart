import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Material's text sizes in two fonts: Bricolage Grotesque for headings, and
/// Atkinson Hyperlegible, made to be easy to read, for the rest. `AppTheme`
/// adds the colors.
///
/// The font files are in `assets/google_fonts`, so text works offline. A new
/// weight or font needs its file there.
abstract final class AppTextTheme {
  static final textTheme = _body.copyWith(
    displayLarge: _heading(_body.displayLarge),
    displayMedium: _heading(_body.displayMedium),
    displaySmall: _heading(_body.displaySmall),
    headlineLarge: _heading(_body.headlineLarge),
    headlineMedium: _heading(_body.headlineMedium),
    headlineSmall: _heading(_body.headlineSmall),
    titleLarge: _heading(_body.titleLarge),
  );

  static final _body = GoogleFonts.atkinsonHyperlegibleNextTextTheme(
    Typography.englishLike2021.merge(
      const TextTheme(
        // These fonts need none of Material's extra spacing.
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

  static TextStyle _heading(TextStyle? size) => GoogleFonts.bricolageGrotesque(
    textStyle: size,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.02 * size!.fontSize!,
    height: 1.1,
  );
}
