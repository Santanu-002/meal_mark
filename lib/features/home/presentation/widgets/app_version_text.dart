import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/async_extensions.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/home/constants/home_strings.dart';
import 'package:meal_mark/features/home/presentation/providers/app_version_provider.dart';

/// The version of the app. Empty if it cannot be read.
class AppVersionText extends ConsumerWidget {
  const AppVersionText({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final version = ref.watch(appVersionProvider);

    return LoadingText(
      switch (version.value) {
        final version? => HomeStrings.versionOf(version),
        null => version.isFirstLoad ? null : '',
      },
      textAlign: TextAlign.center,
      style: context.textTheme.bodySmall?.copyWith(
        color: context.colorScheme.onSurfaceVariant,
      ),
    );
  }
}
