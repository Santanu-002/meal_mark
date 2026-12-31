import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/profile/constants/profile_strings.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:meal_mark/features/profile/presentation/widgets/profile_sheet.dart';

/// Who uses the app. Tapping it changes the profile.
class ProfileCard extends ConsumerWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider).value;
    final email = profile?.email;

    return AppCardTile(
      leading: const ProfileAvatar(),
      title: profile?.displayName ?? ProfileStrings.profile,
      subtitle: email == null ? null : Text(email),
      onTap: () => showAppSheet(context, const ProfileSheet()),
    );
  }
}
