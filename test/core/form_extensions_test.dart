import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_theme.dart';

void main() {
  testWidgets('a form scrolls to its first error, and only then', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final form = GlobalKey<FormState>();
    String? required(String? value) => value!.isEmpty ? 'Required' : null;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: AppScaffold(
          layout: AppScaffoldLayout.scroll,
          footer: AppButton(label: 'Save', onPressed: form.validate),
          body: Form(
            key: form,
            child: Column(
              children: [
                for (var index = 0; index < 20; index++)
                  AppTextField(
                    label: 'Field $index',
                    validator: index == 3 || index == 9 ? required : null,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    Finder input(int index) => find.byType(TextFormField).at(index);
    double offset() => tester
        .state<ScrollableState>(find.byType(Scrollable).first)
        .position
        .pixels;

    /// Returns how far that scrolls, from the end of the page.
    Future<double> save() async {
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.ensureVisible(input(19));
      await tester.pumpAndSettle();
      final before = offset();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      return offset() - before;
    }

    expect(await save(), isNegative);
    expect(find.text('Field 3').hitTestable(), findsOneWidget);
    expect(find.text('Required').hitTestable(), findsOneWidget);

    await tester.enterText(input(3), 'Rice');
    await tester.enterText(input(9), 'Dal');
    expect(await save(), 0);
  });
}
