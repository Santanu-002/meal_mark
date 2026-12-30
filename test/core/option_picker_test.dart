import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';

void main() {
  testWidgets('picks an option, with a splash inside its circle', (
    tester,
  ) async {
    int? picked;
    await tester.pumpWidget(
      MaterialApp(
        home: Material(
          child: OptionPicker(
            label: 'Number',
            selected: 1,
            options: const [1, 2],
            labelOf: (option) => 'Number $option',
            builder: (option) => const SizedBox.square(dimension: 40),
            onSelected: (option) => picked = option,
          ),
        ),
      ),
    );

    await tester.tap(find.bySemanticsLabel('Number 2'));
    expect(picked, 2);

    final splash = tester.widget<InkWell>(find.byType(InkWell).last);
    expect(splash.customBorder, const CircleBorder());
    expect(tester.getSize(find.byType(InkWell).last), const Size(52, 52));
  });
}
