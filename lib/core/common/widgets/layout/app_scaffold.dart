import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

enum AppScaffoldLayout {
  /// Does not scroll. For a [AppScaffold.body] that is itself a list.
  fixed,

  /// Scrolls, starting from the top.
  scroll,

  /// Fills the screen, and scrolls when it does not fit. For a body that uses
  /// [Spacer] or [Expanded].
  fill,
}

/// The layout of every screen: an optional app bar, and a padded body that
/// avoids system bars and stays readable on wide screens.
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    required this.body,
    this.title,
    this.actions = const [],
    this.backgroundColor,
    this.layout = AppScaffoldLayout.fixed,
    this.hasSidePadding = true,
    super.key,
  });

  final Widget body;

  /// The app bar shows if there is a title or any [actions].
  final String? title;
  final List<Widget> actions;
  final Color? backgroundColor;
  final AppScaffoldLayout layout;

  /// Turn off for a body with parts that reach the edges.
  final bool hasSidePadding;

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    // The same check with which the app bar adds its back button.
    final hasBackButton =
        ModalRoute.of(context)?.impliesAppBarDismissal ?? false;
    final padded = Padding(
      padding: EdgeInsets.symmetric(
        horizontal: hasSidePadding ? AppSpacing.lg : 0,
        vertical: AppSpacing.lg,
      ),
      child: body,
    );

    return AnnotatedRegion(
      value: context.isDarkMode
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: backgroundColor,
        appBar: title == null && actions.isEmpty
            ? null
            : AppBar(
                leadingWidth: AppSizes.minTouchTarget,
                // Without a back button, the title lines up with the body.
                titleSpacing: hasBackButton ? 0 : AppSpacing.lg,
                title: title == null ? null : Text(title),
                actions: actions,
              ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSizes.contentMaxWidth,
              ),
              child: SizedBox.expand(
                child: switch (layout) {
                  AppScaffoldLayout.fixed => padded,
                  AppScaffoldLayout.scroll => SingleChildScrollView(
                    child: padded,
                  ),
                  AppScaffoldLayout.fill => CustomScrollView(
                    slivers: [
                      SliverFillRemaining(hasScrollBody: false, child: padded),
                    ],
                  ),
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
