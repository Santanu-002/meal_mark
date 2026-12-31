import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/auth/presentation/widgets/sign_in_banner.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';
import 'package:meal_mark/features/sync/presentation/widgets/sync_settings_form.dart';

/// Everything about sync in one place.
class SyncScreen extends ConsumerWidget {
  const SyncScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(syncSettingsProvider);

    return AppScaffold(
      title: SyncStrings.title,
      layout: AppScaffoldLayout.scroll,
      hasSidePadding: false,
      body: ref.watch(sessionProvider) is Guest
          ? const SidePadding(
              child: SignInBanner(source: AuthSource.syncBanner),
            )
          : AsyncView(
              value: ref.watch(syncStatusProvider),
              onRetry: () => ref.invalidate(syncStatusProvider),
              loading: const SidePadding(child: ListSkeleton()),
              builder: (status) => SyncSettingsForm(status),
            ),
    );
  }
}
