import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/constants/auth_strings.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/auth/presentation/widgets/sign_in_sheet.dart';

/// Signs a guest in, and everyone else out.
class AccountTile extends ConsumerWidget {
  const AccountTile({this.beforeSignOut, super.key});

  /// Anything that needs the account a last time.
  final Future<void> Function()? beforeSignOut;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = authStateForProvider(AuthSource.accountTile);
    ref.showErrorsOf(authState);
    final isGuest = ref.watch(sessionProvider) is Guest;
    final isLoading = !isGuest && ref.watch(authState).isLoading;
    final auth = ref.read(authProvider.notifier);

    return AppTile(
      leading: Icon(isGuest ? AppIcons.signIn : AppIcons.signOut),
      title: isGuest ? AuthStrings.signIn : AuthStrings.signOut,
      trailing: isLoading
          ? const Padding(
              padding: EdgeInsetsDirectional.only(end: AppSpacing.md),
              child: AppSpinner(),
            )
          : const SizedBox.shrink(),
      onTap: isLoading
          ? null
          : isGuest
          ? () => showAppSheet(context, const SignInSheet())
          : () => auth.signOut(
              before: beforeSignOut,
              from: AuthSource.accountTile,
            ),
    );
  }
}
