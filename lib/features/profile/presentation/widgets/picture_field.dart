import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/profile/constants/profile_strings.dart';
import 'package:meal_mark/features/profile/domain/entities/picture_source.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/profile/presentation/widgets/profile_avatar.dart';

/// Changes the user's picture, which is saved at once.
class PictureField extends ConsumerWidget {
  const PictureField({super.key});

  Future<void> _remove(BuildContext context, WidgetRef ref) async {
    final isConfirmed = await showConfirmDialog(
      context,
      title: ProfileStrings.removePictureTitle,
      message: ProfileStrings.removePictureMessage,
      confirmLabel: AppStrings.remove,
    );
    if (isConfirmed && context.mounted) {
      await ref.read(pictureEditorProvider.notifier).remove();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editor = ref.watch(pictureEditorProvider);
    final hasPicture = ref.watch(
      pictureProvider.select((picture) => picture.value != null),
    );
    VoidCallback? choose(PictureSource source) => editor.isLoading
        ? null
        : () => ref.read(pictureEditorProvider.notifier).choose(source);

    return Column(
      spacing: AppSpacing.md,
      children: [
        const ProfileAvatar(size: AppSizes.largeAvatar),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: AppSpacing.sm,
          children: [
            AppActionChip(
              label: ProfileStrings.gallery,
              icon: Icons.photo_library_rounded,
              onPressed: choose(PictureSource.gallery),
            ),
            AppActionChip(
              label: ProfileStrings.camera,
              icon: Icons.photo_camera_rounded,
              onPressed: choose(PictureSource.camera),
            ),
            if (hasPicture)
              AppActionChip(
                label: ProfileStrings.removePicture,
                icon: Icons.delete_rounded,
                onPressed: editor.isLoading
                    ? null
                    : () => _remove(context, ref),
              ),
          ],
        ),
        // A snack bar would be behind the sheet.
        if (editor case AsyncError(:final error))
          Text(
            AppFailure.fromException(error).message,
            textAlign: TextAlign.center,
            style: TextStyle(color: context.colorScheme.error),
          ),
      ],
    );
  }
}
