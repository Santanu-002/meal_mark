import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_theme.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget child) => tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      home: Material(child: Center(child: child)),
    ),
  );

  testWidgets('a group has a heading, and lines only between its tiles', (
    tester,
  ) async {
    final tapped = <String>[];
    await pump(
      tester,
      AppTileGroup(
        title: 'Your meals',
        tiles: [
          for (final title in ['Meals', 'Providers', 'Days off'])
            AppTile(title: title, onTap: () => tapped.add(title)),
        ],
      ),
    );

    expect(
      tester.getSemantics(find.text('Your meals')),
      isSemantics(label: 'Your meals', isHeader: true),
    );
    expect(find.byType(AppCard), findsOneWidget);
    expect(find.byType(Divider), findsNWidgets(2));
    final card = tester.getRect(find.byType(AppCard));
    final line = find.byType(Divider).first;
    expect(tester.getRect(line).left, card.left);
    expect(tester.getRect(line).right, card.right);
    expect(tester.getSize(line).height, 1);
    expect(tester.widget<Divider>(line).indent, isNull);
    await tester.tap(find.text('Providers'));
    expect(tapped, ['Providers']);
  });
}
