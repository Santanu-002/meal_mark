import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:meal_mark/core/theme/app_text_theme.dart';

/// Loads the bundled fonts before the tests in every file, as startup does.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;
  await GoogleFonts.pendingFonts([AppTextTheme.textTheme]);
  await testMain();
}
