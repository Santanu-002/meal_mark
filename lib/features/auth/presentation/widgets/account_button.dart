import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/auth/presentation/widgets/guest_sign_in_button.dart';
import 'package:meal_mark/features/auth/presentation/widgets/sign_out_button.dart';

/// Signs a guest in, and everyone else out.
class AccountButton extends ConsumerWidget {
  const AccountButton({this.beforeSignOut, super.key});

  final Future<void> Function()? beforeSignOut;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      ref.watch(sessionProvider) is Guest
      ? const GuestSignInButton()
      : SignOutButton(beforeSignOut: beforeSignOut);
}
