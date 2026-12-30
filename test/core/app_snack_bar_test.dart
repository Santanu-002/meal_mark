import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_theme.dart';

void main() {
  testWidgets('is fixed to the bottom, and replaces the last message', (
    tester,
  ) async {
    late BuildContext context;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: Builder(
            builder: (current) {
              context = current;
              return const SizedBox();
            },
          ),
        ),
      ),
    );

    context
      ..showSnackBar('First')
      ..showSnackBar('Second', type: AppSnackBarType.error);
    await tester.pumpAndSettle();

    expect(find.text('First'), findsNothing);
    expect(find.text('Second'), findsOneWidget);
    expect(find.byType(Icon), findsNothing);
    final bar = tester.getRect(find.byType(SnackBar));
    final screen = tester.getRect(find.byType(Scaffold));
    expect(bar.bottomLeft, screen.bottomLeft);
    expect(bar.width, screen.width);

    context.showSnackBar('Third', prefix: const Icon(Icons.restaurant));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.restaurant), findsOneWidget);
  });
}
