import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/core/widgets/error_snack_bar.dart';
import 'package:meal_mark/features/auth/presentation/auth_providers.dart';

class SignInPage extends ConsumerWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(authControllerProvider);
    final isLoading = ref.watch(authControllerProvider).isLoading;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.xl,
          children: [
            Text('Meal Mark', style: Theme.of(context).textTheme.headlineLarge),
            FilledButton(
              onPressed: isLoading
                  ? null
                  : ref.read(authControllerProvider.notifier).signIn,
              child: Text(isLoading ? 'Signing in…' : 'Continue with Google'),
            ),
          ],
        ),
      ),
    );
  }
}
