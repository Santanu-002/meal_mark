import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:meal_mark/core/widgets/async_view.dart';
import 'package:meal_mark/features/auth/presentation/auth_providers.dart';

/// Chooses a page depending on whether the user is signed in.
class AuthGate extends ConsumerWidget {
  const AuthGate({required this.signedIn, required this.signedOut, super.key});

  final Widget signedIn;
  final Widget signedOut;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Material(
    child: AsyncView(
      value: ref.watch(signedInProvider),
      onRetry: () => ref.invalidate(signedInProvider),
      builder: (isSignedIn) => isSignedIn ? signedIn : signedOut,
    ),
  );
}
