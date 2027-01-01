import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/time_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';
import 'package:meal_mark/features/meals/presentation/widgets/weekday_names.dart';

/// A weekday that can be turned on or off, with the meal's time that day.
class WeekdayTile extends StatelessWidget {
  const WeekdayTile({
    required this.weekday,
    required this.isOn,
    required this.isDifferent,
    required this.minute,
    required this.onPressed,
    this.takenBy,
    super.key,
  });

  /// From 1 for Monday.
  final int weekday;
  final bool isOn;

  /// Whether it has a time of its own.
  final bool isDifferent;
  final int? minute;

  /// Another vendor who provides the meal that day.
  final Vendor? takenBy;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final names = context.localizations;
    final colors = context.colorScheme;
    final time = isOn ? minute?.asTime : null;
    final onTap = AppHaptic.selection.on(onPressed);
    final (background, foreground) = switch ((isOn, isDifferent)) {
      (true, true) => (colors.tertiary, colors.onTertiary),
      (true, false) => (colors.secondaryContainer, colors.onSecondaryContainer),
      _ => (colors.surface, colors.onSurfaceVariant),
    };

    return Semantics(
      label: [
        names.weekdayName(weekday),
        ?time?.format(context),
        ?takenBy?.name,
      ].join(', '),
      selected: isOn,
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        color: background,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.sm,
          side: isOn
              ? BorderSide.none
              : BorderSide(color: colors.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: AppSizes.control,
            // Seven fit in a row, so large text shrinks to stay inside.
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                children: [
                  Text(
                    names.shortWeekdayName(weekday),
                    style: context.textTheme.titleSmall?.copyWith(
                      color: foreground,
                    ),
                  ),
                  if (takenBy case final vendor?)
                    Icon(
                      AppIcons.dot,
                      size: AppSizes.markDot,
                      color: vendor.color.of(context),
                    )
                  else
                    Text(
                      time?.formatShort(context) ?? '–',
                      style: context.textTheme.labelMedium?.copyWith(
                        color: foreground,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
