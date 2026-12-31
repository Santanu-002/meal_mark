import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/presentation/widgets/guest_sign_in_button.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';

/// Tells a guest that syncing needs an account.
class SyncGuestMessage extends StatelessWidget {
  const SyncGuestMessage({super.key});

  @override
  Widget build(BuildContext context) => const Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.md,
    children: [Text(SyncStrings.signInMessage), GuestSignInButton()],
  );
}
