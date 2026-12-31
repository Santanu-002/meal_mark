import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/async_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';

/// Whoever uses the app.
class ProfileAvatar extends ConsumerWidget {
  const ProfileAvatar({this.size = AppSizes.avatar, super.key});

  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final picture = ref.watch(pictureProvider);
    if (picture.isFirstLoad) {
      return AppSkeleton.partial(child: Bone.circle(size: size));
    }

    return AppProfileAvatar(
      picture: picture.value,
      name: ref.watch(
        profileProvider.select((profile) => profile.value?.displayName),
      ),
      size: size,
    );
  }
}
