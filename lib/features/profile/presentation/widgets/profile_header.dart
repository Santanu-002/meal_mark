import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/async_extensions.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/profile/constants/profile_strings.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/profile/presentation/widgets/name_sheet.dart';
import 'package:meal_mark/features/profile/presentation/widgets/picture_sheet.dart';
import 'package:meal_mark/features/profile/presentation/widgets/profile_avatar.dart';

/// Who uses the app, with buttons to change their picture and name.
class ProfileHeader extends ConsumerWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(pictureEditorProvider);
    final loaded = ref.watch(profileProvider);
    final profile = loaded.value;

    return Column(
      spacing: AppSpacing.xs,
      children: [
        const _Picture(),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // As wide as the button, so that the name is in the middle.
            const SizedBox(width: AppSizes.minTouchTarget),
            Flexible(
              child: LoadingText(
                loaded.isFirstLoad ? null : profile?.displayName ?? '',
                textAlign: TextAlign.center,
                style: context.textTheme.titleLarge,
              ),
            ),
            AppIconButton(
              label: ProfileStrings.changeName,
              icon: Icons.edit_rounded,
              onPressed: () => showAppSheet(context, const NameSheet()),
            ),
          ],
        ),
        if (profile?.email case final email?)
          Text(
            email,
            textAlign: TextAlign.center,
            style: TextStyle(color: context.colorScheme.onSurfaceVariant),
          ),
      ],
    );
  }
}

class _Picture extends ConsumerWidget {
  const _Picture();

  /// How far the button reaches past the picture, when its center is on the
  /// edge of the circle, halfway between the bottom and the side.
  static const double _overhang =
      (AppSizes.minTouchTarget - AppSizes.largeAvatar * (1 - math.sqrt1_2)) / 2;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Stack(
    children: [
      const Padding(
        // On both sides, so that the picture is in the middle.
        padding: EdgeInsets.fromLTRB(_overhang, 0, _overhang, _overhang),
        child: ProfileAvatar(size: AppSizes.largeAvatar),
      ),
      PositionedDirectional(
        end: 0,
        bottom: 0,
        child: AppIconButton(
          label: ProfileStrings.changePicture,
          icon: Icons.photo_camera_rounded,
          variant: AppIconButtonVariant.badge,
          onPressed: ref.watch(pictureEditorProvider).isLoading
              ? null
              : () => showAppSheet(context, const PictureSheet()),
        ),
      ),
    ],
  );
}
