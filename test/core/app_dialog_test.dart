import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';

void main() {
  /// Opens a dialog, taps [button], and returns what the dialog closed with.
  Future<T> answer<T>(
    WidgetTester tester,
    Future<T> Function(BuildContext context) open, {
    required String button,
  }) async {
    late BuildContext context;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (inner) {
            context = inner;
            return const SizedBox();
          },
        ),
      ),
    );
    final result = open(context);
    await tester.pumpAndSettle();
    await tester.tap(find.text(button));
    await tester.pumpAndSettle();
    expect(find.byType(AppDialog), findsNothing);
    return result;
  }

  Future<int?> openNumber(BuildContext context) => showAppDialog<int>(
    context,
    Builder(
      builder: (context) => AppDialog(
        title: 'Price this time',
        content: const Text('95'),
        confirmLabel: 'Save',
        onConfirm: () => Navigator.pop(context, 95),
      ),
    ),
  );

  Future<bool> openQuestion(BuildContext context) => showConfirmDialog(
    context,
    title: 'Remove your picture?',
    confirmLabel: 'Remove',
  );

  testWidgets('a dialog closes with what its button gives', (tester) async {
    expect(await answer(tester, openNumber, button: 'Save'), 95);
  });

  testWidgets('a dialog closes with nothing on Cancel', (tester) async {
    expect(await answer(tester, openNumber, button: 'Cancel'), isNull);
  });

  testWidgets('a question can be only a title and two buttons', (tester) async {
    expect(await answer(tester, openQuestion, button: 'Remove'), isTrue);
    expect(await answer(tester, openQuestion, button: 'Cancel'), isFalse);
  });
}
