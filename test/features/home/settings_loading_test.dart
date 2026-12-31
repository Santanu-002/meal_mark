import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/features/home/presentation/providers/app_version_provider.dart';
import 'package:meal_mark/features/home/presentation/widgets/app_version_text.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/marking_text.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/profile/presentation/widgets/profile_header.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';
import 'package:meal_mark/features/sync/presentation/widgets/sync_status_text.dart';

/// What the settings show of the user, before and after it has loaded.
void main() {
  Future<void> pump(
    WidgetTester tester,
    Widget child, {
    bool isLoaded = false,
  }) => tester.pumpWidget(
    ProviderScope(
      key: ValueKey(isLoaded),
      overrides: [
        profileProvider.overrideWithValue(
          isLoaded
              ? const AsyncData(Profile(id: '1', displayName: 'Asha'))
              : const AsyncLoading(),
        ),
        pictureProvider.overrideWithValue(
          isLoaded ? const AsyncData(null) : const AsyncLoading(),
        ),
        mealsProvider.overrideWithValue(
          isLoaded ? const AsyncData([]) : const AsyncLoading(),
        ),
        syncStatusProvider.overrideWithValue(
          isLoaded ? const AsyncData(null) : const AsyncLoading(),
        ),
        appVersionProvider.overrideWithValue(
          isLoaded ? const AsyncData('1.2.3') : const AsyncLoading(),
        ),
      ],
      child: MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(body: Center(child: child)),
      ),
    ),
  );

  for (final (child, text) in const [
    (MarkingText(), 'By hand'),
    (SyncStatusText(), 'Off'),
    (AppVersionText(), 'Version 1.2.3'),
  ]) {
    testWidgets('“$text” shimmers until it is known', (tester) async {
      await pump(tester, child);
      expect(find.byType(AppSkeleton), findsOneWidget);
      expect(find.text(text), findsNothing);
      final height = tester.getSize(find.byWidget(child)).height;

      await pump(tester, child, isLoaded: true);
      expect(find.byType(AppSkeleton), findsNothing);
      expect(find.text(text), findsOneWidget);
      // Nothing below it moves.
      expect(tester.getSize(find.byWidget(child)).height, height);
    });
  }

  testWidgets('the picture and the name shimmer until they are known', (
    tester,
  ) async {
    const header = ProfileHeader();
    await pump(tester, header);
    expect(find.byType(AppSkeleton), findsNWidgets(2));
    expect(find.byType(AppProfileAvatar), findsNothing);
    // Both can already be changed.
    expect(find.byTooltip('Change your name'), findsOneWidget);
    expect(find.byTooltip('Change your picture'), findsOneWidget);
    final height = tester.getSize(find.byWidget(header)).height;

    await pump(tester, header, isLoaded: true);
    expect(find.byType(AppSkeleton), findsNothing);
    expect(find.byType(AppProfileAvatar), findsOneWidget);
    expect(find.text('Asha'), findsOneWidget);
    expect(tester.getSize(find.byWidget(header)).height, height);
  });
}
