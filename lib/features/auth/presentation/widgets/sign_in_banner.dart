import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/auth/constants/auth_strings.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/auth/presentation/widgets/google_sign_in_button.dart';

/// Tells a guest what signing in is for, and lets them. It can be closed if
/// there is an [onClose].
class SignInBanner extends StatelessWidget {
  const SignInBanner({
    this.source = AuthSource.googleButton,
    this.onClose,
    super.key,
  });

  /// Another one for each screen, as those below the current one stay open.
  final AuthSource source;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) => AppMessageCard(
    title: AuthStrings.bannerTitle,
    message: AuthStrings.bannerMessage,
    onClose: onClose,
    actions: [GoogleSignInButton(source: source)],
  );
}
