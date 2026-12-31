import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';

void main() {
  testWidgets('is read out as selected, together with its text', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppOptionTile(
            title: 'By hand',
            message: 'You mark each meal.',
            isSelected: true,
            onSelected: () {},
          ),
        ),
      ),
    );

    expect(
      tester.getSemantics(find.text('By hand')),
      isSemantics(
        label: 'By hand\nYou mark each meal.',
        isSelected: true,
        isInMutuallyExclusiveGroup: true,
        hasTapAction: true,
      ),
    );
  });
}
