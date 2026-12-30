import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/app/app.dart';
import 'package:meal_mark/app/bootstrap/app_bootstrap.dart';

Future<void> main() async {
  final container = await AppBootstrap.init();
  AppBootstrap.removeSplash();

  runApp(
    UncontrolledProviderScope(container: container, child: const MealMarkApp()),
  );
}
