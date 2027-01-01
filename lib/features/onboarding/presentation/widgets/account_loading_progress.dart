import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/domain/entities/account_opening.dart';

/// How far preparing the account on this phone has come.
class AccountLoadingProgress extends StatelessWidget {
  const AccountLoadingProgress(this.value, {super.key});

  /// Overall progress from 0 to 1 across checking, downloading, saving and
  /// finishing.
  final double value;

  @override
  Widget build(BuildContext context) {
    final title = AccountOpeningProgress.isRestoring(value)
        ? SyncStrings.restoring
        : SyncStrings.opening;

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
