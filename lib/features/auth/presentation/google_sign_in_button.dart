import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:meal_mark/core/widgets/error_snack_bar.dart';
import 'package:meal_mark/features/auth/presentation/auth_providers.dart';

/// Signs in with Google, showing its own progress and errors.
class GoogleSignInButton extends ConsumerWidget {
  const GoogleSignInButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(authControllerProvider);
    final isLoading = ref.watch(authControllerProvider).isLoading;

    return FilledButton.icon(
      onPressed: isLoading
          ? null
          : ref.read(authControllerProvider.notifier).signIn,
      icon: Image.asset(
        'assets/images/google_logo.png',
        width: 20,
        excludeFromSemantics: true,
      ),
      label: Text(isLoading ? 'Signing in…' : 'Continue with Google'),
    );
  }
}
