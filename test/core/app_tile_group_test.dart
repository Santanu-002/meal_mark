import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget child) => tester.pumpWidget(
    MaterialApp(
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
    await tester.tap(find.text('Providers'));
    expect(tapped, ['Providers']);
  });
}
