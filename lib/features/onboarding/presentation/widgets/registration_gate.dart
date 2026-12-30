import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/auth/presentation/widgets/sign_out_button.dart';
import 'package:meal_mark/features/onboarding/presentation/screens/name_screen.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';

/// Asks signed-in users for their name before letting them into the app.
class RegistrationGate extends ConsumerWidget {
  const RegistrationGate({
    required this.userId,
    required this.builder,
    super.key,
  });

  final String userId;
  final Widget Function(Profile profile) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = profileProvider(userId);
    final profile = ref.watch(provider);

    if (!profile.hasValue) {
      return Scaffold(
        appBar: AppBar(actions: const [SignOutButton()]),
        body: AsyncView(
          value: profile,
          onRetry: () => ref.invalidate(provider),
          builder: builder,
        ),
      );
    }
    if (profile.requireValue.isRegistered) return builder(profile.requireValue);
    return NameScreen(
      suggestion: profile.requireValue.googleName,
      onSubmitted: ref.read(provider.notifier).saveName,
    );
  }
}
