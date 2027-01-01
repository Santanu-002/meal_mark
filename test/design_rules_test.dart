import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Screens and widgets take every look from the theme and the tokens.
void main() {
  final rules = <String, RegExp>{
    'no private widgets, and no methods that return widgets': RegExp(
      r'^class _\w+ extends \w*Widget\b'
      r'|^ +(static )?(Widget|List<Widget>) (?!build\()\w+\(',
      multiLine: true,
    ),
    'no color of their own': RegExp(
      r'\bColor\(0x|\bColors\.(?!transparent)|\bAppColors\.(light|dark)\b',
    ),
    'no corner radius of their own': RegExp(r'Radius\.circular\([1-9]'),
    'no font size or weight of their own': RegExp(
      r'\bfontSize: \d|\bfontWeight:',
    ),
    'no gap or size of their own': RegExp(
      r'\b(width|height|dimension|size|iconSize|strokeWidth|spacing|runSpacing'
      r'|horizontal|vertical|top|bottom|left|right|start|end): '
      r'([2-9]|\d\d)|\bwidth: 1\.|EdgeInsets(Directional)?\.all\([1-9]',
    ),
    'context shorthands instead of long lookups': RegExp(
      r'\b(Theme|Navigator|MaterialLocalizations)\s*\.of\(|\bNavigator\.pop\('
      r'|\bMediaQuery\s*\.(of|sizeOf|widthOf|heightOf|textScalerOf'
      r'|disableAnimationsOf)\(',
    ),
  };

  final widgets = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .map((file) => (file.path.replaceAll(r'\', '/'), file))
      .where(
        (source) =>
            source.$1.contains('/core/common/widgets/') ||
            source.$1.contains('/presentation/screens/') ||
            source.$1.contains('/presentation/widgets/'),
      );

  for (final MapEntry(key: name, value: banned) in rules.entries) {
    test(name, () {
      expect(widgets, isNotEmpty);
      expect([
        for (final (path, file) in widgets)
          for (final match in banned.allMatches(file.readAsStringSync()))
            '$path: ${match[0]}',
      ], isEmpty);
    });
  }

  test('icons and asset paths are only in their constants', () {
    final others = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .map((file) => (file.path.replaceAll(r'\', '/'), file))
        .where((source) => !source.$1.contains('/core/constants/'));
    final banned = RegExp(
      r'''\b(Cupertino)?Icons\.|\bIconData\(|['"]assets/''',
    );

    expect([
      for (final (path, file) in others)
        for (final match in banned.allMatches(file.readAsStringSync()))
          '$path: ${match[0]}',
    ], isEmpty);
  });
}
