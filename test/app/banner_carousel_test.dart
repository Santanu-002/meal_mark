import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' show right;
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/home/domain/entities/settings_banner.dart';
import 'package:meal_mark/features/home/presentation/widgets/banner_page_dots.dart';
import 'package:meal_mark/features/home/presentation/widgets/settings_banner_card.dart';

import 'test_app.dart';

void main() {
  const signIn = SettingsBanner.signIn;
  const notifications = SettingsBanner.notifications;
  late TestApp app;

  setUp(() {
    app = TestApp();
    app.phone.allowed = false;
  });

  Future<void> openSettings(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
  }

  Future<void> openAsGuest(WidgetTester tester) async {
    await app.addMeal(Guest.id, autoFrom: DateTime.now());
    await app.pump(tester, session: const Guest());
    await openSettings(tester);
  }

  Finder cardOf(SettingsBanner banner) => find.byWidgetPredicate(
    (widget) => widget is SettingsBannerCard && widget.banner == banner,
  );

  double leftOf(WidgetTester tester, SettingsBanner banner) =>
      tester.getTopLeft(cardOf(banner)).dx;

  int dotOf(WidgetTester tester) =>
      tester.widget<BannerPageDots>(find.byType(BannerPageDots)).current;

  /// Waits for one slide, and checks that [from] leaves to the left and [to]
  /// comes from the right.
  Future<void> expectSlide(
    WidgetTester tester, {
    required SettingsBanner from,
    required SettingsBanner to,
  }) async {
    final start = leftOf(tester, from);
    var fromLeft = start;
    var toLeft = double.infinity;
    var steps = 0;
    while (leftOf(tester, to) != start) {
      await tester.pump(const Duration(milliseconds: 50));
      final isMoving = leftOf(tester, from) != start;
      final isThere = leftOf(tester, to) == start;
      if (!isMoving || isThere) continue;
      steps++;
      expect(leftOf(tester, from), lessThan(fromLeft));
      expect(leftOf(tester, to), lessThan(toLeft));
      expect(leftOf(tester, to), greaterThan(start));
      fromLeft = leftOf(tester, from);
      toLeft = leftOf(tester, to);
      expect(steps, lessThan(20));
    }
    expect(steps, greaterThan(3));
    await tester.pumpAndSettle();
  }

  testWidgets('slides on forward without an end', (tester) async {
    await openAsGuest(tester);
    expect(cardOf(signIn).hitTestable(), findsOneWidget);

    for (var round = 0; round < 3; round++) {
      await expectSlide(tester, from: signIn, to: notifications);
      expect(dotOf(tester), 1);
      expect(cardOf(signIn).hitTestable(), findsNothing);
      await expectSlide(tester, from: notifications, to: signIn);
      expect(dotOf(tester), 0);
    }
  });

  testWidgets('can be swiped both ways, also past the ends', (tester) async {
    await openAsGuest(tester);
    for (final (distance, dot) in [
      (-300.0, 1),
      (-300.0, 0),
      (300.0, 1),
      (300.0, 0),
      // Too short.
      (100.0, 0),
      (-100.0, 0),
    ]) {
      await tester.drag(
        cardOf(dot == 0 && distance.abs() == 300 ? notifications : signIn)
            .hitTestable()
            .first,
        Offset(distance, 0),
        warnIfMissed: false,
      );
      await tester.pumpAndSettle();
      expect(dotOf(tester), dot, reason: '$distance');
    }

    await tester.fling(cardOf(signIn), const Offset(-60, 0), 1000);
    await tester.pumpAndSettle();
    expect(dotOf(tester), 1);
  });

  testWidgets('waits five more seconds after a swipe', (tester) async {
    await openAsGuest(tester);
    await tester.pump(const Duration(milliseconds: 3500));
    await tester.drag(cardOf(signIn), const Offset(-300, 0));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(milliseconds: 100));
    expect(dotOf(tester), 1);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(dotOf(tester), 0);
  });

  testWidgets('says which banner each dot is for', (tester) async {
    await openAsGuest(tester);
    for (final (label, isSelected) in [
      ('Message 1 of 2', true),
      ('Message 2 of 2', false),
    ]) {
      final dot = find.bySemanticsLabel(label);
      expect(
        tester.getSemantics(dot),
        isSemantics(isButton: true, isSelected: isSelected, hasTapAction: true),
      );
      expect(tester.getSize(dot).shortestSide, greaterThanOrEqualTo(24));
    }
  });

  testWidgets('goes where a dot says', (tester) async {
    await openAsGuest(tester);
    Future<void> tapDot(int index) async {
      await tester.tap(
        find
            .descendant(
              of: find.byType(BannerPageDots),
              matching: find.byType(GestureDetector),
            )
            .at(index),
      );
      await tester.pumpAndSettle();
    }

    await tapDot(1);
    expect(dotOf(tester), 1);
    await tapDot(1);
    expect(dotOf(tester), 1);
    await tapDot(0);
    expect(dotOf(tester), 0);
  });

  testWidgets('shows the other one alone once one is closed', (tester) async {
    await openAsGuest(tester);
    await tester.drag(cardOf(signIn), const Offset(-300, 0));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: cardOf(notifications),
        matching: find.byTooltip('Close'),
      ),
    );
    await tester.pumpAndSettle();

    expect(cardOf(notifications), findsNothing);
    expect(find.byType(BannerPageDots), findsNothing);
    expect(cardOf(signIn).hitTestable(), findsOneWidget);
    await tester.pump(const Duration(seconds: 11));
    expect(cardOf(signIn).hitTestable(), findsOneWidget);
  });

  testWidgets('stands still if the phone has animations off', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await openAsGuest(tester);
    await tester.pump(const Duration(seconds: 11));
    expect(dotOf(tester), 0);

    await tester.drag(cardOf(signIn), const Offset(-300, 0));
    await tester.pump();
    expect(dotOf(tester), 1);
    expect(cardOf(notifications).hitTestable(), findsOneWidget);
  });

  testWidgets('offers sync next to the notifications', (tester) async {
    app.stored.add(asha);
    app.syncReturns(right(asha));
    app.offerSync();
    await app.addMeal('1', autoFrom: DateTime.now());
    await app.pump(tester, session: const SignedIn('1'));
    await tester.closeSheet();
    await openSettings(tester);
    expect(cardOf(SettingsBanner.sync).hitTestable(), findsOneWidget);

    await expectSlide(tester, from: SettingsBanner.sync, to: notifications);
    await expectSlide(tester, from: notifications, to: SettingsBanner.sync);
    // Sync is on, and only the other one is left.
    await tester.tapText('Turn on sync');
    expect(cardOf(SettingsBanner.sync), findsNothing);
    await tester.ensureVisible(cardOf(notifications));
    await tester.pump();
    expect(cardOf(notifications).hitTestable(), findsOneWidget);
  });
}
