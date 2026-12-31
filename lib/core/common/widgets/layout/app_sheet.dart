import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/layout/side_padding.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Opens an [AppSheet] from the bottom of the screen. Returns what it closes
/// with, if anything.
Future<T?> showAppSheet<T>(BuildContext context, Widget sheet) =>
    showModalBottomSheet<T>(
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
    this.hasSidePadding = true,
    super.key,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;

  /// Turn off for [children] with parts that reach the edges.
  final bool hasSidePadding;

  @override
  Widget build(BuildContext context) {
    final subtitle = this.subtitle;

    return SingleChildScrollView(
      padding: EdgeInsets.only(
        bottom: AppSpacing.lg + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          SidePadding(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                Text(title, style: context.textTheme.headlineSmall),
                if (subtitle != null) Text(subtitle),
              ],
            ),
          ),
          for (final child in children)
            hasSidePadding ? SidePadding(child: child) : child,
        ],
      ),
    );
  }
}
