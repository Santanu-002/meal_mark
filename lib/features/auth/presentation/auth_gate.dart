import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:meal_mark/core/widgets/async_view.dart';
import 'package:meal_mark/features/auth/presentation/auth_providers.dart';
import 'package:meal_mark/features/auth/presentation/sign_in_page.dart';

/// Shows [child] to signed-in users and the sign-in page to everyone else.
class AuthGate extends ConsumerWidget {
  const AuthGate({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Material(
    child: AsyncView(
      value: ref.watch(signedInProvider),
      onRetry: () => ref.invalidate(signedInProvider),
      builder: (isSignedIn) => isSignedIn ? child : const SignInPage(),
    ),
  );
}
