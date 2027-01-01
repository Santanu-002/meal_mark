import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/theme/app_colors.dart';
import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/features/payments/domain/account.dart';
import 'package:meal_mark/features/payments/presentation/widgets/balance_text.dart';

void main() {
  final date = DateTime.utc(2027);
  final red = AppColors.light.errorMessage.text;
  final green = AppColors.light.successMessage.text;

  /// Each part of the text that has a color of its own.
  Future<Map<String, Color>> colorsOf(
    WidgetTester tester, {
    required String text,
    int due = 0,
    int dueLater = 0,
    int advance = 0,
    int unpricedMeals = 0,
  }) async {
    final account = Account(
      unpaid: [
        if (due > 0) (date: date, paise: due, isDue: true),
        if (dueLater > 0) (date: date, paise: dueLater, isDue: false),
      ],
      advance: advance,
      bill: null,
      billTotal: 0,
      unpricedMeals: unpricedMeals,
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(body: BalanceText(account)),
      ),
    );

    final colors = <String, Color>{};
    tester.widget<Text>(find.text(text)).textSpan!.visitChildren((span) {
      if (span case TextSpan(:final text?, style: TextStyle(:final color?))) {
        colors[text] = color;
      }
      return true;
    });
    return colors;
  }

  testWidgets('only what is due now is red', (tester) async {
    expect(
      await colorsOf(
        tester,
        due: 20000,
        dueLater: 8000,
        text: '₹200 due · ₹80 on this bill',
      ),
      {'₹200 due': red},
    );
  });

  testWidgets('what is paid ahead is green, also next to a due', (
    tester,
  ) async {
    expect(
      await colorsOf(
        tester,
        due: 28000,
        advance: 292000,
        text: '₹280 due · ₹2,920 paid ahead',
      ),
      {'₹280 due': red, '₹2,920 paid ahead': green},
    );
  });

  testWidgets('nothing to pay has no color', (tester) async {
    expect(await colorsOf(tester, text: 'Nothing due'), isEmpty);
    expect(
      await colorsOf(tester, unpricedMeals: 2, text: '2 meals without a price'),
      isEmpty,
    );
  });
}
