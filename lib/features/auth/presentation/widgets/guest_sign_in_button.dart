import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/auth/constants/auth_strings.dart';
import 'package:meal_mark/features/auth/presentation/widgets/sign_in_sheet.dart';

/// Opens a sign-in sheet so a guest stays on this screen.
class GuestSignInButton extends StatelessWidget {
  const GuestSignInButton({super.key});

  @override
  Widget build(BuildContext context) => AppButton(
    label: AuthStrings.signIn,
    variant: AppButtonVariant.text,
    onPressed: () => showAppSheet(context, const SignInSheet()),
  );
}
