import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Opens an [AppSheet] from the bottom of the screen.
Future<void> showAppSheet(BuildContext context, Widget sheet) =>
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: AppSizes.contentMaxWidth),
      builder: (_) => sheet,
    );

/// The layout of every bottom sheet. It scrolls, and stays above the keyboard.
class AppSheet extends StatelessWidget {
  const AppSheet({
    required this.title,
    required this.children,
    this.subtitle,
    super.key,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final subtitle = this.subtitle;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.lg + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.xs,
            children: [
              Text(title, style: context.textTheme.headlineSmall),
              if (subtitle != null) Text(subtitle),
            ],
          ),
          ...children,
        ],
      ),
    );
  }
}
