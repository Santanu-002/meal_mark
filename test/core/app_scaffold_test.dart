import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_theme.dart';

void main() {
  testWidgets('the title lines up with the body, or follows the back button', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const AppScaffold(title: 'Home', body: Text('Body')),
      ),
    );
    expect(
      tester.getTopLeft(find.text('Home')).dx,
      tester.getTopLeft(find.text('Body')).dx,
    );

    tester
        .state<NavigatorState>(find.byType(Navigator))
        .push<void>(
          MaterialPageRoute(
            builder: (_) => const AppScaffold(title: 'Details', body: Text('')),
          ),
        )
        .ignore();
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.arrow_back_ios_new_rounded), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Details')).dx,
      tester.getTopRight(find.byType(BackButton)).dx,
    );
  });
}
