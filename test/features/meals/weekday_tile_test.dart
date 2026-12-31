import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/features/meals/presentation/widgets/weekday_tile.dart';

import '../../core/haptics.dart';

void main() {
  testWidgets('a weekday plays its haptic, also for a screen reader', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    final played = recordHaptics(tester);
    var taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Center(
          child: WeekdayTile(
            weekday: DateTime.monday,
            isOn: true,
            isDifferent: false,
            minute: null,
            onPressed: () => taps++,
          ),
        ),
      ),
    );

    await tester.tap(find.byType(WeekdayTile));
    tester.semantics.tap(find.semantics.byLabel('Monday'));
    await tester.pumpAndSettle();
    expect(played, ['selectionClick', 'selectionClick']);
    expect(taps, 2);
    semantics.dispose();
  });
}
