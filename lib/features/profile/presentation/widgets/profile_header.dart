import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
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

    return Column(
      spacing: AppSpacing.xs,
      children: [
        const EditableProfileAvatar(),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // As wide as the button, so that the name is in the middle.
            const SizedBox(width: AppSizes.minTouchTarget),
            Flexible(
              // Beside the button together, or its height would separate them.
              child: Column(
                spacing: AppSpacing.xxs,
                children: [
                  LoadingText(
                    loaded.isFirstLoad ? null : profile?.displayName ?? '',
                    textAlign: TextAlign.center,
                    style: context.textTheme.titleLarge,
                  ),
                  if (profile?.email case final email?)
                    Text(
                      email,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
            AppIconButton(
              label: ProfileStrings.changeName,
              icon: AppIcons.edit,
              onPressed: () => showAppSheet(context, const NameSheet()),
            ),
          ],
        ),
      ],
    );
  }
}
