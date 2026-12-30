import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';

/// Today's date. It moves on at midnight, and on returning to the app.
final todayProvider = Provider<DateTime>((ref) {
  final now = DateTime.now();
  final untilTomorrow = DateTime(
    now.year,
    now.month,
    now.day + 1,
  ).difference(now);
  final timer = Timer(untilTomorrow, ref.invalidateSelf);
  final lifecycle = AppLifecycleListener(onShow: ref.invalidateSelf);
  ref
    ..onDispose(timer.cancel)
    ..onDispose(lifecycle.dispose);
  return now.dateOnly;
});
