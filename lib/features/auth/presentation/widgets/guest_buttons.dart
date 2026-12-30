import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/features/auth/constants/auth_strings.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';

/// Lets the user in without an account.
class SkipSignInButton extends ConsumerWidget {
  const SkipSignInButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => TextButton(
    onPressed: ref.watch(authProvider).isLoading
        ? null
        : ref.read(sessionProvider.notifier).continueAsGuest,
    child: const Text(AuthStrings.skipForNow),
  );
}

/// Takes a guest back to the welcome screen to sign in.
class GuestSignInButton extends ConsumerWidget {
  const GuestSignInButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => TextButton(
    onPressed: ref.read(sessionProvider.notifier).leaveGuest,
    child: const Text(AuthStrings.signIn),
  );
}
