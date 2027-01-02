import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/feedback/error_message.dart';
import 'package:meal_mark/core/common/widgets/layout/app_scaffold.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';

/// Fills in for a page that does not exist, or that is about something that is
/// gone, such as a provider that another phone replaced.
class NotFoundPage extends StatelessWidget {
  const NotFoundPage({this.onLeave, super.key});

  /// Goes back to the page before by default.
  final VoidCallback? onLeave;

  @override
  Widget build(BuildContext context) => AppScaffold(
    title: AppStrings.notFoundTitle,
    body: ErrorMessage(
      message: AppStrings.notFound,
      actionLabel: onLeave == null ? AppStrings.goBack : AppStrings.goHome,
      onAction: onLeave ?? context.navigator.maybePop,
    ),
  );
}
