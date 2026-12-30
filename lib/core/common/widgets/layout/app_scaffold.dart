import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// The layout of every screen: an optional app bar, and a padded body that
/// avoids system bars and stays readable on wide screens.
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    required this.body,
    this.title,
    this.actions = const [],
    this.backgroundColor,
    this.isScrollable = false,
    super.key,
  });

  final Widget body;

  /// The app bar shows if there is a title or any [actions].
  final String? title;
  final List<Widget> actions;
  final Color? backgroundColor;

  /// Lets [body] fill the screen, and scroll when it does not fit. Leave this
  /// off if [body] is itself a list.
  final bool isScrollable;

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    final padded = Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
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
                child: isScrollable
                    ? CustomScrollView(
                        slivers: [
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: padded,
                          ),
                        ],
                      )
                    : padded,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
