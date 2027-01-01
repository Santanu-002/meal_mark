import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/label_color.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';

/// The icon and color of a meal or vendor. Without a color, the app chooses it.
typedef Look<T> = ({T icon, LabelColor? color});

/// Chooses an icon and a color. Closes with the new [Look].
class LookSheet<T> extends StatefulWidget {
  const LookSheet({
    required this.look,
    required this.icons,
    required this.dataOf,
    required this.labelOf,
    required this.colors,
    super.key,
  });

  final Look<T> look;
  final List<T> icons;
  final IconData Function(T icon) dataOf;
  final String Function(T icon) labelOf;
  final List<LabelColor?> colors;

  @override
  State<LookSheet<T>> createState() => _LookSheetState<T>();
}

class _LookSheetState<T> extends State<LookSheet<T>> {
  late var _look = widget.look;

  @override
  Widget build(BuildContext context) {
    final (:icon, :color) = _look;

    return AppSheet(
      title: MealsStrings.look,
      children: [
        Center(
          child: RoundIcon(
            widget.dataOf(icon),
            color: color?.of(context),
            size: AppSizes.iconPreview,
          ),
        ),
        AppTabs({
          MealsStrings.icon: OptionPicker(
            selected: icon,
            options: widget.icons,
            labelOf: widget.labelOf,
            builder: (icon) =>
                RoundIcon(widget.dataOf(icon), color: color?.of(context)),
            onSelected: (icon) =>
                setState(() => _look = (icon: icon, color: color)),
          ),
          MealsStrings.color: OptionPicker(
            selected: color,
            options: widget.colors,
            labelOf: (color) => color == null
                ? MealsStrings.automaticColor
                : MealsStrings.colorOf(color),
            builder: (color) => RoundIcon(
              color == null ? AppIcons.automatic : null,
              color: color?.of(context),
            ),
            onSelected: (color) =>
                setState(() => _look = (icon: icon, color: color)),
          ),
        }),
        AppButton(
          label: AppStrings.save,
          onPressed: () => context.navigator.pop(_look),
        ),
      ],
    );
  }
}
