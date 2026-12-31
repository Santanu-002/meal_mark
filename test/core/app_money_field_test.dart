import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';

void main() {
  testWidgets('accepts a pasted amount, and nothing that is not one', (
    tester,
  ) async {
    int? paise;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppMoneyField(
            label: 'Amount',
            initialPaise: 8050,
            onChanged: (value) => paise = value,
          ),
        ),
      ),
    );
    expect(find.text('80.50'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '₹1,200');
    expect(paise, 120000);
    for (final text in ['12.345', '12345678', 'abc']) {
      await tester.enterText(find.byType(TextFormField), text);
      expect(find.text('1200'), findsOneWidget);
    }
  });
}
