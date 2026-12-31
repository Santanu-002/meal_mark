import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/auth/constants/auth_strings.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';

class SignOutButton extends ConsumerWidget {
  const SignOutButton({
    this.label = AuthStrings.signOut,
    this.beforeSignOut,
    super.key,
  });

  final String label;

  /// Anything that needs the account a last time.
  final Future<void> Function()? beforeSignOut;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = authStateForProvider(AuthSource.signOutButton);
    ref.showErrorsOf(authState);

    return AppButton(
      label: label,
      variant: AppButtonVariant.text,
      isLoading: ref.watch(authState).isLoading,
      onPressed: () => ref
          .read(authProvider.notifier)
          .signOut(before: beforeSignOut, from: AuthSource.signOutButton),
    );
  }
}
