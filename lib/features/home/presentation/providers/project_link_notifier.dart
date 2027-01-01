import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/common/mixins/action_runner.dart';
import 'package:meal_mark/features/home/domain/entities/project_link.dart';
import 'package:meal_mark/features/home/presentation/providers/home_di_providers.dart';

final projectLinkProvider = AsyncNotifierProvider<ProjectLinkNotifier, void>(
  ProjectLinkNotifier.new,
);

/// Opens the pages of this project, outside the app.
class ProjectLinkNotifier extends AsyncNotifier<void> with ActionRunner {
  @override
  FutureOr<void> build() {}

  Future<bool> open(ProjectLink link) =>
      run(() => ref.read(settingsRepositoryProvider).openLink(link));
}
