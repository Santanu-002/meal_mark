import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_assets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/constants/auth_strings.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';

/// Signs in with Google, showing its own progress and errors. It spins until the
/// page closes, as the account still has to be looked up.
class GoogleSignInButton extends ConsumerWidget {
  const GoogleSignInButton({
    this.source = AuthSource.googleButton,
    this.isInSheet = false,
    super.key,
  });

  final AuthSource source;

  /// Shows errors below, as a sheet covers the snack bar.
  final bool isInSheet;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = authStateForProvider(source);
    if (!isInSheet) ref.showErrorsOf(authState);

    final button = AppButton(
      label: AuthStrings.continueWithGoogle,
      icon: Image.asset(
        AppAssets.googleLogo,
        width: AppSizes.icon,
        excludeFromSemantics: true,
      ),
      isLoading:
          ref.watch(authState).isLoading ||
          ref.watch(sessionProvider) is SignedIn,
      onPressed: () => ref.read(authProvider.notifier).signIn(from: source),
    );
    return isInSheet ? ErrorBelow(provider: authState, child: button) : button;
  }
}
