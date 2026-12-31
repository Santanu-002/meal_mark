import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Someone's [picture] in a circle. Without one, the first letter of their
/// [name].
class AppProfileAvatar extends StatelessWidget {
  const AppProfileAvatar({
    required this.picture,
    required this.name,
    this.size = AppSizes.avatar,
    super.key,
  });

  final Uint8List? picture;
  final String? name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final letter = _Letter(name, size: size);

    return ClipOval(
      child: ColoredBox(
        color: context.colorScheme.secondaryContainer,
        child: SizedBox.square(
          dimension: size,
          child: switch (picture) {
            null => letter,
            final picture => Image.memory(
              picture,
              fit: BoxFit.cover,
              gaplessPlayback: true,
              excludeFromSemantics: true,
              errorBuilder: (_, _, _) => letter,
            ),
          },
        ),
      ),
    );
  }
}

class _Letter extends StatelessWidget {
  const _Letter(this.name, {required this.size});

  final String? name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final letter = name?.characters.firstOrNull?.toUpperCase();
    final color = context.colorScheme.onSecondaryContainer;

    return Center(
      child: letter == null
          ? Icon(Icons.person_rounded, size: size / 2, color: color)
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
