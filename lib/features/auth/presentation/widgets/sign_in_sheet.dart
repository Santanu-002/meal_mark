import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/auth/constants/auth_strings.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/auth/presentation/widgets/google_sign_in_button.dart';

/// Lets a guest sign in with Google without leaving the current screen.
class SignInSheet extends ConsumerWidget {
  const SignInSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(sessionProvider, (_, next) {
      if (next is SignedIn) context.navigator.pop();
    });

    return const AppSheet(
      title: AuthStrings.signIn,
      subtitle: AuthStrings.signInSheetMessage,
      children: [
        GoogleSignInButton(source: AuthSource.signInSheet, isInSheet: true),
      ],
    );
  }
}
