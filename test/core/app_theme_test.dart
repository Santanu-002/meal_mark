import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_colors.dart';
import 'package:meal_mark/core/theme/app_theme.dart';

double contrast(Color a, Color b) {
  final (x, y) = (a.computeLuminance() + 0.05, b.computeLuminance() + 0.05);
  return max(x, y) / min(x, y);
}

void main() {
  for (final theme in [AppTheme.light, AppTheme.dark]) {
    final mode = theme.brightness.name;
    final colors = AppColors.of(theme.brightness);

    test('$mode text is readable on its background', () {
      final pairs = {
        'brand': (colors.onBrand, colors.brand),
        'brand text': (colors.brandText, colors.surface),
        'brand tint': (colors.ink, colors.brandTint),
        'selected': (colors.onSelected, colors.selected),
        'accent': (AppColors.softBlack, colors.accent),
        'action': (colors.onAction, colors.action),
        'paper': (colors.ink, colors.paper),
        'muted': (colors.inkMuted, colors.paper),
        'success': (colors.successMessage.text, colors.successMessage.tint),
        'error': (colors.errorMessage.text, colors.errorMessage.tint),
        'error on a page': (colors.errorMessage.text, colors.paper),
        'error on a card': (colors.errorMessage.text, colors.surface),
        'warning': (colors.warningMessage.text, colors.warningMessage.tint),
        'info': (colors.infoMessage.text, colors.infoMessage.tint),
      };

      for (final MapEntry(key: name, value: (text, background))
          in pairs.entries) {
        expect(
          contrast(text, background),
          greaterThanOrEqualTo(4.5),
          reason: name,
        );
      }
    });

    testWidgets('$mode follows the device setting', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = theme.brightness;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      late BuildContext context;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          home: Builder(
            builder: (current) {
              context = current;
              return const SizedBox();
            },
          ),
        ),
      );

      expect(context.colors, same(colors));
      expect(context.theme.scaffoldBackgroundColor, colors.paper);
      final text = context.textTheme;
      for (final style in [
        text.displaySmall,
        text.headlineSmall,
        text.titleLarge,
        text.titleSmall,
        text.bodyLarge,
        text.bodySmall,
        text.labelLarge,
      ]) {
        expect(style!.color, colors.ink);
      }
    });
  }
}
