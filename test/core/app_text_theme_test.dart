import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:meal_mark/core/theme/app_text_theme.dart';
import 'package:meal_mark/core/theme/app_theme.dart';

void main() {
  test('every text style has a bundled font', () async {
    final text = AppTheme.light.textTheme;

    // Throws if a font file is missing.
    await GoogleFonts.pendingFonts();

    expect(text.displaySmall!.fontFamily, 'Figtree_800');
    expect(AppTextTheme.appBarTitle.fontFamily, 'Figtree_600');
    expect(text.labelLarge!.fontFamily, 'Figtree_600');
    expect(text.titleSmall!.fontFamily, 'Figtree_600');
    expect(text.bodyLarge!.fontFamily, 'Figtree_regular');
  });
}
