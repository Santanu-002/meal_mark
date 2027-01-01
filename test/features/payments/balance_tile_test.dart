import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_colors.dart';
import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/features/meals/domain/entities/label_color.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/payments/domain/account.dart';
import 'package:meal_mark/features/payments/presentation/widgets/balance_tile.dart';
import 'package:meal_mark/features/payments/presentation/widgets/tile_amount.dart';

void main() {
  final date = DateTime.utc(2027);
  final red = AppColors.light.errorMessage.text;
  final green = AppColors.light.successMessage.text;

  Future<void> pump(
    WidgetTester tester, {
    int due = 0,
    int dueLater = 0,
    int advance = 0,
    int unpricedMeals = 0,
  }) => tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(
        body: BalanceTile(
          const Vendor(id: 's', name: 'Sharma Tiffin', color: LabelColor.green),
          Account(
            unpaid: [
              if (due > 0) (date: date, paise: due, isDue: true),
              if (dueLater > 0) (date: date, paise: dueLater, isDue: false),
            ],
            advance: advance,
            bill: null,
            billTotal: 0,
            unpricedMeals: unpricedMeals,
          ),
          onTap: () {},
        ),
      ),
    ),
  );

  void expectShown(
    WidgetTester tester,
    String text, [
    String? amount,
    Color? color,
  ]) {
    expect(find.text(text), findsOneWidget);
    if (amount == null) return expect(find.byType(TileAmount), findsNothing);
    expect(tester.widget<Text>(find.text(amount)).style!.color, color);
  }

  testWidgets('shows what is due first, in red', (tester) async {
    await pump(tester, due: 20000, dueLater: 8000);
    expectShown(tester, 'Due now · ₹80 later', '₹200', red);

    await pump(tester, due: 28000, advance: 292000);
    expectShown(tester, 'Due now · ₹2,920 advance', '₹280', red);
  });

  testWidgets('then an advance, in green', (tester) async {
    await pump(tester, advance: 144000);
    expectShown(tester, 'Advance left', '₹1,440', green);

    await pump(tester, advance: 144000, dueLater: 8000);
    expectShown(tester, 'Advance left · ₹80 later', '₹1,440', green);
  });

  testWidgets('then what is not due yet, in the color of text', (tester) async {
    await pump(tester, dueLater: 56000);
    expectShown(
      tester,
      'Not due yet',
      '₹560',
      AppTheme.light.textTheme.titleLarge!.color,
    );
  });

  testWidgets('shows no amount if there is none', (tester) async {
    await pump(tester);
    expectShown(tester, 'Nothing due');

    await pump(tester, unpricedMeals: 2);
    expectShown(tester, '2 meals without a price');
  });

  testWidgets('leaves the same space on both sides', (tester) async {
    await pump(tester, due: 352000);
    final card = tester.getRect(find.byType(AppCard));
    expect(
      card.right - tester.getRect(find.text('₹3,520')).right,
      tester.getRect(find.byType(RoundIcon)).left - card.left,
    );
  });

  testWidgets('fits a large amount on a small phone with large text', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(320, 640)
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);

    await pump(tester, due: 1234567850, dueLater: 1234567850);
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.text('Sharma Tiffin')).width, greaterThan(60));
  });
}
