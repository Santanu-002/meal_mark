import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/home/presentation/widgets/banner_page_dots.dart';
import 'package:meal_mark/features/meals/data/datasources/holiday_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';

import 'test_app.dart';

/// The banners on home.
void main() {
  late TestApp app;

  const holiday = 'Your meals are off';
  const gap = 'Did you eat as usual?';
  const blocked = 'Notifications are off on this phone';
  const marking = 'Mark meals automatically?';
  const payments = 'Track what you pay?';

  setUp(() => app = TestApp());

  DateTime daysAgo(int days) => DateTime.now().subtract(Duration(days: days));

  /// From today.
  Future<void> goAway() => HolidayLocalDataSource(app.database).saveRule(
    Guest.id,
    HolidayRule(
      id: 'away',
      dates: HolidayDates.range(from: DateTime.now().dateOnly),
    ),
  );

  /// Opens the app anew, with what is saved on the phone.
  Future<void> launch(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await app.pump(tester, session: const Guest());
    // The message about what was marked meanwhile goes away.
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  }

  for (final (title, setUpFor) in <(String, Future<void> Function())>[
    (
      holiday,
      () async {
        await app.addMeal(Guest.id, autoFrom: DateTime.now());
        await goAway();
      },
    ),
    (gap, () => app.addMeal(Guest.id, autoFrom: daysAgo(10))),
    (
      blocked,
      () async {
        app.phone.allowed = false;
        await app.addMeal(Guest.id, autoFrom: DateTime.now(), notifies: true);
      },
    ),
    (marking, () => app.addMeal(Guest.id)),
    (
      payments,
      () async {
        await MealLocalDataSource(app.database).saveVendor(
          Guest.id,
          const Vendor(id: 'sharma', name: 'Sharma', color: VendorColor.orange),
        );
        await app.addMeal(
          Guest.id,
          autoFrom: DateTime.now(),
          vendorId: 'sharma',
        );
      },
    ),
  ]) {
    testWidgets('"$title" looks like the others, and can be closed', (
      tester,
    ) async {
      await setUpFor();
      await launch(tester);
      final banner = find.ancestor(
        of: find.text(title),
        matching: find.byType(AppMessageCard),
      );
      final button = find.descendant(
        of: banner,
        matching: find.byType(AppButton),
      );
      final close = find.descendant(
        of: banner,
        matching: find.byTooltip('Close'),
      );
      expect(
        tester.widget<AppButton>(button.first).variant,
        AppButtonVariant.primary,
      );
      // In the corner.
      final corner = tester.getTopRight(banner);
      expect((tester.getTopRight(close) - corner).distance, lessThan(16));

      await tester.closeBanner();
      expect(banner, findsNothing);
      await launch(tester);
      expect(banner, findsNothing);
    });
  }

  testWidgets('questions come back after a while, and answers do not', (
    tester,
  ) async {
    app.phone.allowed = false;
    await app.addMeal(Guest.id, autoFrom: daysAgo(10), notifies: true);
    await goAway();
    await launch(tester);
    for (var i = 0; i < 3; i++) {
      await tester.closeBanner();
    }
    expect(find.byType(AppMessageCard), findsNothing);

    await launch(tester);
    await launch(tester);
    expect(find.byType(AppMessageCard), findsNothing);
    await launch(tester);
    expect(find.text(holiday), findsOneWidget);
    expect(find.text(gap), findsOneWidget);
    expect(find.text(blocked), findsNothing);
  });

  testWidgets('several slide in one place, always forward', (tester) async {
    app.phone.allowed = false;
    await app.addMeal(Guest.id, autoFrom: daysAgo(10), notifies: true);
    await goAway();
    await tester.pumpWidget(const SizedBox());
    await app.pump(tester, session: const Guest());

    final cards = find.byType(AppMessageCard);
    expect(cards, findsNWidgets(3));
    expect(tester.widget<BannerPageDots>(find.byType(BannerPageDots)).count, 3);
    // Equal, so that the meals below stay where they are.
    final sizes = {for (var i = 0; i < 3; i++) tester.getSize(cards.at(i))};
    expect(sizes, hasLength(1));
    final below = tester.getTopLeft(find.text('Today'));

    for (final title in [holiday, gap, blocked, holiday, gap]) {
      expect(find.text(title).hitTestable(), findsOneWidget);
      for (final other in {holiday, gap, blocked}.difference({title})) {
        expect(find.text(other).hitTestable(), findsNothing);
      }
      // Until the next one starts to come in, from the right.
      await tester.pump(const Duration(milliseconds: 4900));
      await tester.pump(const Duration(milliseconds: 150));
      await tester.pump(const Duration(milliseconds: 100));
      expect(tester.getTopLeft(find.text(title)).dx, lessThan(40));
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(find.text('Today')), below);
    }
  });

  testWidgets('a closed question comes back after two days', (tester) async {
    await app.addMeal(Guest.id, autoFrom: daysAgo(10));
    await launch(tester);
    await tester.closeBanner();
    expect(find.text(gap), findsNothing);

    final preferences = await SharedPreferences.getInstance();
    await preferences.setInt(
      'banner_closed_at_home_gap',
      daysAgo(2).millisecondsSinceEpoch,
    );
    await launch(tester);
    expect(find.text(gap), findsOneWidget);
  });
}
