import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/error/app_exception.dart';

void main() {
  testWidgets('a page that cannot load has a way back and another try', (
    tester,
  ) async {
    var tries = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => AsyncPage(
                  title: 'Sharma',
                  value: const AsyncError<int>(
                    NetworkException(),
                    StackTrace.empty,
                  ),
                  onRetry: () => tries++,
                  builder: (_) => const SizedBox.shrink(),
                ),
              ),
            ),
            child: const Text('Open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text('Sharma'), findsOneWidget);
    expect(find.text(AppStrings.noInternetConnection), findsOneWidget);
    await tester.tap(find.text(AppStrings.tryAgain));
    expect(tries, 1);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Open'), findsOneWidget);
  });
}
