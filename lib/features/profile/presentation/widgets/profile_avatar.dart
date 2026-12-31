import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';

/// The first letter of the user's name.
class ProfileAvatar extends ConsumerWidget {
  const ProfileAvatar({this.size = AppSizes.avatar, super.key});

  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(
      profileProvider.select((profile) => profile.value?.displayName),
    );
    final initial = name?.characters.firstOrNull?.toUpperCase();
    final color = context.colorScheme.onSecondaryContainer;

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: context.colorScheme.secondaryContainer,
      ),
      child: initial == null
          ? Icon(Icons.person_rounded, size: size / 2, color: color)
          : Text(
              initial,
              // It has to fit the circle.
              textScaler: TextScaler.noScaling,
              style: context.textTheme.titleMedium?.copyWith(
                color: color,
                fontSize: size / 2,
                height: 1,
              ),
            ),
    );
  }
}
