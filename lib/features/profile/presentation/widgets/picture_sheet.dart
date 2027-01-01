import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/profile/constants/profile_strings.dart';
import 'package:meal_mark/features/profile/domain/entities/picture_source.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';

/// Asks where the user's new picture comes from, or removes the one they have.
/// Whoever opens it shows the errors of [pictureEditorProvider].
class PictureSheet extends ConsumerWidget {
  const PictureSheet({super.key});

  Future<void> _remove(BuildContext context, WidgetRef ref) async {
    final editor = ref.read(pictureEditorProvider.notifier);
    final isConfirmed = await showConfirmDialog(
      context,
      title: ProfileStrings.removePictureTitle,
      confirmLabel: AppStrings.remove,
    );
    if (!isConfirmed) return;
    if (context.mounted) context.navigator.pop();
    await editor.remove();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasPicture = ref.watch(
      pictureProvider.select((picture) => picture.value != null),
    );
    void choose(PictureSource source) {
      context.navigator.pop();
      ref.read(pictureEditorProvider.notifier).choose(source);
    }

    return AppSheet(
      title: ProfileStrings.pictureTitle,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.sm,
          children: [
            AppCardTile(
              leading: const Icon(AppIcons.gallery),
              title: ProfileStrings.gallery,
              onTap: () => choose(PictureSource.gallery),
            ),
            AppCardTile(
              leading: const Icon(AppIcons.camera),
              title: ProfileStrings.camera,
              onTap: () => choose(PictureSource.camera),
            ),
            if (hasPicture)
              AppCardTile(
                leading: const Icon(AppIcons.delete),
                title: ProfileStrings.removePicture,
                onTap: () => _remove(context, ref),
              ),
          ],
        ),
      ],
    );
  }
}
