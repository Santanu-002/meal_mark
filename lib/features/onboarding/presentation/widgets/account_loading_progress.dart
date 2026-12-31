import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';

/// How far the meals of the account have come.
class AccountLoadingProgress extends StatelessWidget {
  const AccountLoadingProgress(this.value, {super.key});

  /// From 0 to 1, or null until the account turns out to have meals.
  final double? value;

  @override
  Widget build(BuildContext context) {
    final title = value == null ? SyncStrings.opening : SyncStrings.restoring;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.md,
        children: [
          const RoundIcon(Icons.cloud_download_rounded),
          Text(
            title,
            style: context.textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          LinearProgressIndicator(value: value, semanticsLabel: title),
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
