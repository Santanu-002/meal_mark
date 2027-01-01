import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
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
    expect(find.byIcon(AppIcons.back), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Details')).dx,
      tester.getTopRight(find.byType(BackButton)).dx,
    );
  });

  testWidgets('a page scrolls up to the app bar, above a fixed footer', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const AppScaffold(
          title: 'Page',
          layout: AppScaffoldLayout.scroll,
          footer: Text('Footer'),
          body: SizedBox(height: 2000, child: Text('Body')),
        ),
      ),
    );
    final footer = tester.getRect(find.text('Footer'));
    final scroll = tester.getRect(find.byType(SingleChildScrollView));
    expect(scroll.top, tester.getRect(find.byType(AppBar)).bottom);
    expect(scroll.bottom, lessThanOrEqualTo(footer.top));

    await tester.drag(find.text('Body'), const Offset(0, -300));
    await tester.pump();
    expect(tester.getRect(find.text('Footer')), footer);
  });
}
