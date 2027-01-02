import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';

/// How far preparing the account on this phone has come.
class AccountLoadingProgress extends StatelessWidget {
  const AccountLoadingProgress(this.restored, {super.key});

  /// How much of the account's meals is here, from 0 to 1. Null as long as the
  /// account may be new, without any.
  final num? restored;

  @override
  Widget build(BuildContext context) {
    final title = restored == null
        ? SyncStrings.opening
        : SyncStrings.restoring;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.md,
        children: [
          const RoundIcon(AppIcons.download),
          Text(
            title,
            style: context.textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          LinearProgressIndicator(
            // Shows that it has started.
            value: 0.1 + 0.9 * (restored ?? 0),
            semanticsLabel: title,
          ),
          Text(
            SyncStrings.openingHelp,
            style: TextStyle(color: context.colorScheme.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
