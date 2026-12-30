import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_assets.dart';
import 'package:meal_mark/features/auth/constants/auth_strings.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';

/// Signs in with Google, showing its own progress and errors.
class GoogleSignInButton extends ConsumerWidget {
  const GoogleSignInButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(authProvider);
    final isLoading = ref.watch(authProvider).isLoading;

    return FilledButton.icon(
      onPressed: isLoading ? null : ref.read(authProvider.notifier).signIn,
      icon: Image.asset(
        AppAssets.googleLogo,
        width: 20,
        excludeFromSemantics: true,
      ),
      label: Text(
        isLoading ? AuthStrings.signingIn : AuthStrings.continueWithGoogle,
      ),
    );
  }
}
