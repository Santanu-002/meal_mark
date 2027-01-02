import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/app/broken_part.dart';
import 'package:meal_mark/app/startup_error_app.dart';
import 'package:meal_mark/core/constants/app_strings.dart';

void main() {
  testWidgets('offers another try when the app cannot start', (tester) async {
    var tries = 0;
    await tester.pumpWidget(StartupErrorApp(onRetry: () => tries++));

    expect(find.text(AppStrings.cannotStart), findsOneWidget);
    await tester.tap(find.text(AppStrings.tryAgain));
    expect(tries, 1);
  });

  testWidgets('a broken part needs nothing around it', (tester) async {
    await tester.pumpWidget(const BrokenPart());
    expect(find.text(AppStrings.partIsBroken), findsOneWidget);

    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: Column(children: [BrokenPart()]),
      ),
    );
    expect(find.text(AppStrings.partIsBroken), findsOneWidget);
  });
}
