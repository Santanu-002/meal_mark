import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/profile/constants/profile_strings.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/profile/presentation/widgets/picture_sheet.dart';
import 'package:meal_mark/features/profile/presentation/widgets/profile_avatar.dart';

/// The picture of the user, with a camera button on its edge to change it.
class EditableProfileAvatar extends ConsumerWidget {
  const EditableProfileAvatar({super.key});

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
          icon: AppIcons.camera,
          variant: AppIconButtonVariant.badge,
          onPressed: ref.watch(pictureEditorProvider).isLoading
              ? null
              : () => showAppSheet(context, const PictureSheet()),
        ),
      ),
    ],
  );
}
