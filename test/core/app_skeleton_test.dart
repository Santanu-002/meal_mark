import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_theme.dart';

void main() {
  Future<void> pump(WidgetTester tester, AsyncValue<String> value) =>
      tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: AppScaffold(
            body: AsyncView(value: value, onRetry: () {}, builder: Text.new),
          ),
        ),
      );

  testWidgets('loading shimmers only when it takes a while', (tester) async {
    PaintingEffect? effect() =>
        tester.widget<Skeletonizer>(find.bySubtype<Skeletonizer>()).effect;

    await pump(tester, const AsyncLoading());
    expect(effect(), const SolidColorEffect(color: Colors.transparent));

    await tester.pump(AppSkeleton.delay);
    expect(effect(), isA<ShimmerEffect>());

    await pump(tester, const AsyncData('Lunch'));
    expect(find.byType(AppSkeleton), findsNothing);
    expect(find.text('Lunch'), findsOneWidget);
  });

  testWidgets('a round icon is one plain shape, without its color', (
    tester,
  ) async {
    await pump(tester, const AsyncLoading());

    expect(find.byIcon(AppIcons.dot), findsNothing);
    expect(find.bySubtype<Bone>(), findsNWidgets(3));
  });

  testWidgets('a screen reader hears that it is loading, and nothing else', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, const AsyncLoading());

    expect(find.bySemanticsLabel('Loading'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('title')), findsNothing);
    semantics.dispose();
  });
}
