import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/features/home/constants/home_strings.dart';
import 'package:meal_mark/features/home/domain/entities/project_link.dart';
import 'package:meal_mark/features/home/presentation/providers/project_link_notifier.dart';

/// Where users can support the project, or say what is wrong.
class AboutSection extends ConsumerWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(projectLinkProvider);
    final links = ref.read(projectLinkProvider.notifier);

    return AppTileGroup(
      title: HomeStrings.about,
      tiles: [
        AppTile(
          leading: const Icon(AppIcons.star),
          title: HomeStrings.starOnGitHub,
          trailing: const TileChevron(outside: true),
          onTap: () => links.open(ProjectLink.repository),
        ),
        AppTile(
          leading: const Icon(AppIcons.report),
          title: HomeStrings.reportProblem,
          trailing: const TileChevron(outside: true),
          onTap: () => links.open(ProjectLink.newIssue),
        ),
      ],
    );
  }
}
