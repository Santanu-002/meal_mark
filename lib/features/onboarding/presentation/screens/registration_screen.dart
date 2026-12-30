import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/auth/presentation/widgets/sign_out_button.dart';
import 'package:meal_mark/features/onboarding/presentation/widgets/name_form.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';

/// Asks new users for their name, once their profile has loaded.
class RegistrationScreen extends ConsumerWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider).value;

    if (profile == null) {
      return Scaffold(
        appBar: AppBar(actions: const [SignOutButton()]),
        body: AsyncView(
          value: ref.watch(profileSyncProvider),
          onRetry: () => ref.invalidate(profileSyncProvider),
          builder: (_) => const Center(child: CircularProgressIndicator()),
        ),
      );
    }
    return FillPage(
      child: NameForm(
        suggestion: profile.googleName,
        onSubmitted: (name) =>
            ref.read(profileSyncProvider.notifier).saveName(profile.id, name),
      ),
    );
  }
}
