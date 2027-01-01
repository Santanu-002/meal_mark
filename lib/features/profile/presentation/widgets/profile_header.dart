import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/async_extensions.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/profile/constants/profile_strings.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/profile/presentation/widgets/editable_profile_avatar.dart';
import 'package:meal_mark/features/profile/presentation/widgets/name_sheet.dart';

/// Who uses the app, with buttons to change their picture and name.
class ProfileHeader extends ConsumerWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(pictureEditorProvider);
    final loaded = ref.watch(profileProvider);
    final profile = loaded.value;

    return Center(
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSizes.profileMaxWidth),
        child: Column(
          children: [
            const EditableProfileAvatar(),
            const SizedBox(height: AppSpacing.sm),
            LoadingText(
              loaded.isFirstLoad ? null : profile?.displayName ?? '',
              textAlign: TextAlign.center,
              style: context.textTheme.titleLarge,
            ),
            if (profile?.email case final email?)
              Text(
                email,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: context.colorScheme.onSurfaceVariant),
              ),
            AppButton(
              label: ProfileStrings.edit,
              variant: AppButtonVariant.plain,
              onPressed: () => showAppSheet(context, const NameSheet()),
            ),
          ],
        ),
      ),
    );
  }
}
