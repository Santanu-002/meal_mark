import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/buttons/app_icon_button.dart';
import 'package:meal_mark/core/common/widgets/layout/app_card.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Asks or tells the user something, with [actions] below it.
class AppMessageCard extends StatelessWidget {
  const AppMessageCard({
    required this.title,
    required this.message,
    required this.actions,
    this.onClose,
    super.key,
  });

  final String title;
  final String message;
  final List<Widget> actions;

  /// Adds a button to close it, in the corner.
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final onClose = this.onClose;

    return Stack(
      fit: StackFit.passthrough,
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            // In a carousel, the actions of all cards are in the same place.
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: AppSpacing.sm,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.sm,
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                      end: onClose == null ? 0 : AppSizes.minTouchTarget,
                    ),
                    child: Text(title, style: context.textTheme.titleMedium),
                  ),
                  Text(message),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.sm,
                children: actions,
              ),
            ],
          ),
        ),
        if (onClose != null)
          PositionedDirectional(
            top: AppSpacing.xs,
            end: AppSpacing.xs,
            child: AppIconButton(
              label: AppStrings.close,
              icon: AppIcons.close,
              onPressed: onClose,
            ),
          ),
      ],
    );
  }
}
