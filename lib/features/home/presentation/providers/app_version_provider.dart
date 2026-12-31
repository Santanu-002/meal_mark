import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/home/presentation/providers/home_di_providers.dart';

/// The version of the app, such as 1.0.0.
final appVersionProvider = FutureProvider<String>(
  (ref) async =>
      (await ref.watch(settingsRepositoryProvider).getVersion()).orThrow,
);
