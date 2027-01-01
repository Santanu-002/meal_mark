import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';

/// The first letter of [name], or a person if there is no name, in a circle of
/// [size].
class ProfileLetter extends StatelessWidget {
  const ProfileLetter(this.name, {required this.size, super.key});

  final String? name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final letter = name?.characters.firstOrNull?.toUpperCase();
    final color = context.colorScheme.onSecondaryContainer;

    return Center(
      child: letter == null
          ? Icon(AppIcons.person, size: size / 2, color: color)
          : ExcludeSemantics(
              child: Text(
                letter,
                // It has to fit the circle.
                textScaler: TextScaler.noScaling,
                style: context.textTheme.titleMedium?.copyWith(
                  color: color,
                  fontSize: size / 2,
                  height: 1,
                ),
              ),
            ),
    );
  }
}
