import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/home/constants/home_strings.dart';
import 'package:meal_mark/features/home/domain/entities/day_part.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';

/// It moves on with the day, and on returning to the app.
final dayPartProvider = Provider<DayPart>((ref) {
  final now = DateTime.now();
  final timer = Timer(
    DayPart.nextStartAfter(now).difference(now),
    ref.invalidateSelf,
  );
  final lifecycle = AppLifecycleListener(onShow: ref.invalidateSelf);
  ref
    ..onDispose(timer.cancel)
    ..onDispose(lifecycle.dispose);
  return DayPart.at(now);
});

/// Greets the user by their first name, once they gave it.
final greetingProvider = Provider<String>((ref) {
  final part = ref.watch(dayPartProvider);
  final name = ref.watch(
    profileProvider.select((profile) => profile.value?.firstName),
  );
  return name == null
      ? HomeStrings.greetingFor(part)
      : HomeStrings.greetingOf(name, part);
});
