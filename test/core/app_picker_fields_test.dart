import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_theme.dart';

void main() {
  final form = GlobalKey<FormState>();

  Future<void> pump(WidgetTester tester, Widget field) => tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(
        body: Form(key: form, child: field),
      ),
    ),
  );

  testWidgets('dropdown picks from its menu, including no value', (
    tester,
  ) async {
    const names = {null: 'No provider', 'a': 'Sharma', 'b': 'Canteen'};
    String? value = 'a';
    await pump(
      tester,
      StatefulBuilder(
        builder: (_, setState) => AppDropdown<String?>(
          label: 'Provider',
          value: value,
          options: names.keys.toList(),
          labelOf: (option) => names[option]!,
          onChanged: (option) => setState(() => value = option),
        ),
      ),
    );

    for (final option in [null, 'b']) {
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      await tester.tap(find.text(names[option]!).hitTestable().last);
      await tester.pumpAndSettle();
      expect(value, option);
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        names[option],
      );
    }
  });

  testWidgets('date field needs a date, then gives one without a time', (
    tester,
  ) async {
    DateTime? value;
    await pump(
      tester,
      StatefulBuilder(
        builder: (_, setState) => AppDateField(
          label: 'From',
          value: value,
          firstDate: DateTime.utc(2027, 1, 10),
          lastDate: DateTime.utc(2027, 1, 31),
          validator: (date) => date == null ? 'Choose one' : null,
          onChanged: (date) => setState(() => value = date),
        ),
      ),
    );
    expect(form.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('Choose one'), findsOneWidget);

    await tester.tap(find.text('Choose a date'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('15'));
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(value, DateTime.utc(2027, 1, 15));
    expect(find.text('Jan 15, 2027'), findsOneWidget);
    expect(form.currentState!.validate(), isTrue);
  });

  testWidgets('time field keeps its time when closed', (tester) async {
    TimeOfDay? picked;
    await pump(
      tester,
      AppTimeField(
        label: 'Time',
        value: const TimeOfDay(hour: 13, minute: 30),
        onChanged: (time) => picked = time,
      ),
    );
    await tester.tap(find.text('1:30 PM'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(picked, isNull);

    await tester.tap(find.text('1:30 PM'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(picked, const TimeOfDay(hour: 13, minute: 30));
  });
}
