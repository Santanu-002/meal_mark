import 'package:material_ui/material_ui.dart';

/// Text and background colors for a status message.
typedef StatusColors = ({Color text, Color tint});

/// The Meal Mark palette: Lime in light mode, Forest in dark mode.
///
/// Read it with `context.colors`.
class AppColors {
  const AppColors._({
    required this.brand,
    required this.onBrand,
    required this.brandText,
    required this.brandTint,
    required this.accent,
    required this.selected,
    required this.onSelected,
    required this.action,
    required this.onAction,
    required this.paper,
    required this.surface,
    required this.ink,
    required this.inkMuted,
    required this.line,
    required this.lineStrong,
    required this.plate,
    required this.successMessage,
    required this.errorMessage,
    required this.warningMessage,
    required this.infoMessage,
    required this.vendors,
    required this.onVendor,
  });

  // The same in both modes.
  static const softBlack = Color(0xFF1B2015);
  static const softWhite = Color(0xFFFDFEFA);
  static const error = Color(0xFFD0372B);
  static const onStatus = softWhite;

  static const light = AppColors._(
    brand: Color(0xFFC5EC57),
    onBrand: softBlack,
    brandText: Color(0xFF4A6212),
    brandTint: Color(0xFFE9F8BD),
    accent: Color(0xFFFF8A5C),
    selected: Color(0xFFC5EC57),
    onSelected: softBlack,
    action: softBlack,
    onAction: softWhite,
    paper: Color(0xFFF5F7EE),
    surface: softWhite,
    ink: softBlack,
    inkMuted: Color(0xFF565D4C),
    line: Color(0xFFDCE1D0),
    lineStrong: Color(0xFF79826B),
    plate: Color(0xFFE9F8BD),
    successMessage: (text: Color(0xFF17683B), tint: Color(0xFFDCF3E4)),
    errorMessage: (text: Color(0xFFB32A20), tint: Color(0xFFFDE4E0)),
    warningMessage: (text: Color(0xFF855000), tint: Color(0xFFFDEECB)),
    infoMessage: (text: Color(0xFF1F56B3), tint: Color(0xFFE0EAFD)),
    vendors: [
      Color(0xFFC2530A),
      Color(0xFF2E7D32),
      Color(0xFF1F6FC4),
      Color(0xFF7B3FB5),
      Color(0xFFC2337A),
      Color(0xFF0B7A75),
      Color(0xFF8A6200),
      Color(0xFF795548),
    ],
    onVendor: softWhite,
  );

  static const dark = AppColors._(
    brand: Color(0xFF123D2E),
    onBrand: Color(0xFFF8FBF7),
    brandText: Color(0xFFA9D8BD),
    brandTint: Color(0xFF1B5440),
    accent: Color(0xFFF3C94B),
    selected: Color(0xFFA9D8BD),
    onSelected: softBlack,
    action: softWhite,
    onAction: softBlack,
    paper: Color(0xFF0C1A14),
    surface: Color(0xFF15271F),
    ink: Color(0xFFEEF5F0),
    inkMuted: Color(0xFFA3B5AB),
    line: Color(0xFF284036),
    lineStrong: Color(0xFF6F877B),
    plate: Color(0xFFCFE5D6),
    successMessage: (text: Color(0xFF6FD39B), tint: Color(0xFF143A26)),
    errorMessage: (text: Color(0xFFFF9D92), tint: Color(0xFF46201C)),
    warningMessage: (text: Color(0xFFF7C264), tint: Color(0xFF42310F)),
    infoMessage: (text: Color(0xFF93B9FF), tint: Color(0xFF1A2F52)),
    vendors: [
      Color(0xFFFF9D5C),
      Color(0xFF7FD187),
      Color(0xFF82B8FF),
      Color(0xFFC79BF2),
      Color(0xFFFF92C4),
      Color(0xFF5ED3CB),
      Color(0xFFF3C94B),
      Color(0xFFC9A594),
    ],
    onVendor: softBlack,
  );

  static AppColors of(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;

  final Color brand;
  final Color onBrand;
  final Color brandText;
  final Color brandTint;
  final Color accent;

  /// The picked option among several, such as a chip or a date. Also fills
  /// meal icons and tonal buttons.
  final Color selected;
  final Color onSelected;
  final Color action;
  final Color onAction;
  final Color paper;
  final Color surface;
  final Color ink;
  final Color inkMuted;
  final Color line;
  final Color lineStrong;
  final Color plate;
  final StatusColors successMessage;
  final StatusColors errorMessage;
  final StatusColors warningMessage;
  final StatusColors infoMessage;

  /// Orange, green, blue, purple, pink, teal, amber and brown.
  final List<Color> vendors;

  /// Icons on [vendors].
  final Color onVendor;
}
