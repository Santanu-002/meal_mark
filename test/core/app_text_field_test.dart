import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_theme.dart';

void main() {
  testWidgets('keeps the label above the field while typing', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const Scaffold(
          body: AppTextField(label: 'Weight', hint: '70', suffix: Text('kg')),
        ),
      ),
    );
    final label = tester.getRect(find.text('Weight'));
    expect(
      label.bottom,
      lessThan(tester.getTopLeft(find.byType(TextField)).dy),
    );
    expect(find.text('70'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '65');
    await tester.pumpAndSettle();

    expect(tester.getRect(find.text('Weight')), label);
    expect(find.text('kg'), findsOneWidget);
    expect(
      tester.getSemantics(find.byType(EditableText)),
      isSemantics(label: 'Weight', isTextField: true),
    );
  });

  testWidgets('shows an outside error until validation finds another', (
    tester,
  ) async {
    final form = GlobalKey<FormState>();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Form(
            key: form,
            child: AppTextField(
              label: 'Name',
              errorText: 'Taken',
              validator: (value) => value!.isEmpty ? 'Required' : null,
            ),
          ),
        ),
      ),
    );
    expect(find.text('Taken'), findsOneWidget);

    form.currentState!.validate();
    await tester.pumpAndSettle();
    expect(find.text('Required'), findsOneWidget);
    expect(find.text('Taken'), findsNothing);

    await tester.enterText(find.byType(TextField), 'Asha');
    expect(form.currentState!.validate(), isTrue);
  });
}
