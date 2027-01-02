import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/app/app.dart';
import 'package:meal_mark/app/bootstrap/app_bootstrap.dart';
import 'package:meal_mark/app/broken_part.dart';
import 'package:meal_mark/app/startup_error_app.dart';

Future<void> main() async {
  // While developing, the error itself is of more use.
  if (kReleaseMode) ErrorWidget.builder = (_) => const BrokenPart();
  try {
    final container = await AppBootstrap.init();
    runApp(
      UncontrolledProviderScope(
        container: container,
        child: const MealMarkApp(),
      ),
    );
  } catch (error, stackTrace) {
    log('Startup failed', error: error, stackTrace: stackTrace);
    runApp(const StartupErrorApp(onRetry: main));
  } finally {
    AppBootstrap.removeSplash();
  }
}
