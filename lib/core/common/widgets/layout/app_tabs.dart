import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Shows one of [tabs] at a time, by their labels. It is as tall as the tallest
/// of them, so that what is below stays in place.
class AppTabs extends StatelessWidget {
  const AppTabs(this.tabs, {super.key});

  final Map<String, Widget> tabs;

  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: tabs.length,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        TabBar(
          onTap: (_) => AppHaptic.selection.play(),
          tabs: [for (final label in tabs.keys) Tab(text: label)],
        ),
        Builder(
          builder: (context) {
            final selected = DefaultTabController.of(context);
            return ListenableBuilder(
              listenable: selected,
              builder: (_, _) => IndexedStack(
                index: selected.index,
                children: [...tabs.values],
              ),
            );
          },
        ),
      ],
    ),
  );
}
