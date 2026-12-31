import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_assets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/constants/auth_strings.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';

/// Signs in with Google, showing its own progress and errors.
class GoogleSignInButton extends ConsumerWidget {
  const GoogleSignInButton({this.source = AuthSource.googleButton, super.key});

  final AuthSource source;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = authStateForProvider(source);
    ref.showErrorsOf(authState);

    return AppButton(
      label: AuthStrings.continueWithGoogle,
      icon: Image.asset(
        AppAssets.googleLogo,
        width: AppSizes.icon,
        excludeFromSemantics: true,
      ),
      isLoading: ref.watch(authState).isLoading,
      onPressed: () => ref.read(authProvider.notifier).signIn(from: source),
    );
  }
}
