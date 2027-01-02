import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:meal_mark/app/router/routes/app_route.dart';
import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';

import 'test_app.dart';

void main() {
  late TestApp app;

  setUp(() => app = TestApp());

  testWidgets('a page that does not exist leads home', (tester) async {
    await app.addMeal(Guest.id);
    await app.pump(tester, session: const Guest());
    final context = tester.element(find.byType(AppScaffold).first);
    GoRouter.of(context).go('/nowhere');
    await tester.pumpAndSettle();
    expect(find.text('Page not found'), findsOneWidget);

    await tester.tapText('Go to home');
    expect(find.byTooltip('Settings'), findsOneWidget);
  });

  testWidgets('a provider that is gone says so, and leads back', (
    tester,
  ) async {
    await app.addMeal(Guest.id);
    await app.pump(tester, session: const Guest());
    final context = tester.element(find.byType(AppScaffold).first);
    unawaited(
      GoRouter.of(context).pushNamed(
        AppRoute.vendorAccount.name,
        queryParameters: {AppRoute.idParameter: 'gone'},
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Page not found'), findsOneWidget);

    await tester.tapText('Go back');
    expect(find.byTooltip('Settings'), findsOneWidget);
  });

  testWidgets('a bill that is gone says so, and leads back', (tester) async {
    await app.addMeal(Guest.id);
    await app.pump(tester, session: const Guest());
    final context = tester.element(find.byType(AppScaffold).first);
    unawaited(
      GoRouter.of(context).pushNamed(
        AppRoute.bill.name,
        pathParameters: {AppRoute.dateParameter: '2026-12-01'},
        queryParameters: {AppRoute.idParameter: 'gone'},
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('This page is not there'), findsOneWidget);

    await tester.tapText('Go back');
    expect(find.byTooltip('Settings'), findsOneWidget);
  });
}
