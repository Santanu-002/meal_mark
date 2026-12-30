import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/app/startup_error_app.dart';
import 'package:meal_mark/core/constants/app_strings.dart';

void main() {
  testWidgets('offers another try when the app cannot start', (tester) async {
    var tries = 0;
    await tester.pumpWidget(StartupErrorApp(onRetry: () => tries++));

    expect(find.text(AppStrings.somethingWentWrong), findsOneWidget);
    await tester.tap(find.text(AppStrings.tryAgain));
    expect(tries, 1);
  });
}
