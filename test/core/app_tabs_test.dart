import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';

void main() {
  testWidgets('shows one tab at a time, without moving what is below', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Material(
          child: Column(
            children: [
              AppTabs({
                'Short': SizedBox(height: 40, child: Text('One')),
                'Tall': SizedBox(height: 90, child: Text('Two')),
              }),
              Text('Below'),
            ],
          ),
        ),
      ),
    );
    expect(find.text('One'), findsOneWidget);
    expect(find.text('Two'), findsNothing);
    final below = tester.getTopLeft(find.text('Below'));

    await tester.tap(find.text('Tall'));
    await tester.pumpAndSettle();
    expect(find.text('One'), findsNothing);
    expect(find.text('Two'), findsOneWidget);
    expect(tester.getTopLeft(find.text('Below')), below);
  });
}
