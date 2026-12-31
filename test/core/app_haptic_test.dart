import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_status.dart';
import 'package:meal_mark/core/theme/app_theme.dart';

import 'haptics.dart';

void main() {
  late List<String> played;

  Future<void> pump(WidgetTester tester, Widget child) async {
    played = recordHaptics(tester);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(body: Center(child: child)),
      ),
    );
  }

  testWidgets('a button plays its haptic, unless it is disabled', (
    tester,
  ) async {
    await pump(tester, AppButton(label: 'Save', onPressed: () {}));
    await tester.tap(find.text('Save'));
    expect(played, ['lightImpact']);

    await pump(tester, const AppButton(label: 'Save', onPressed: null));
    await tester.tap(find.text('Save'));
    expect(played, isEmpty);
  });

  testWidgets('a switch plays the selection haptic', (tester) async {
    await pump(
      tester,
      AppSwitchField(label: 'On', value: false, onChanged: (_) {}),
    );
    await tester.tap(find.text('On'));
    expect(played, ['selectionClick']);
  });

  testWidgets('the back button of a page plays its haptic', (tester) async {
    await pump(tester, const Text('Home'));
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .push<void>(
          MaterialPageRoute(
            builder: (_) => const AppScaffold(title: 'Page', body: Text('')),
          ),
        )
        .ignore();
    await tester.pumpAndSettle();
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(played, ['lightImpact']);
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('a dropdown plays when it opens and when an option is picked', (
    tester,
  ) async {
    await pump(
      tester,
      AppDropdown(
        label: 'Plates',
        value: 1,
        options: const [1, 2],
        labelOf: (option) => '$option',
        onChanged: (_) {},
      ),
    );
    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();
    expect(played, ['lightImpact']);

    await tester.tap(find.widgetWithText(MenuItemButton, '2').last);
    await tester.pumpAndSettle();
    expect(played, ['lightImpact', 'selectionClick']);
  });

  testWidgets('an invalid form and an error message play the error haptic', (
    tester,
  ) async {
    final form = GlobalKey<FormState>();
    await pump(
      tester,
      Form(
        key: form,
        child: AppTextField(validator: (_) => 'Required'),
      ),
    );
    expect(form.validate(), isFalse);
    tester
        .element(find.byType(Form))
        .showSnackBar('Failed', type: AppStatus.error);
    await tester.pumpAndSettle();
    expect(played, ['errorNotification', 'errorNotification']);
  });
}
