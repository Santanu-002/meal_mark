import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:meal_mark/app.dart';
import 'package:meal_mark/core/config/env.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: Env.supabaseUrl,
    publishableKey: Env.supabasePublishableKey,
  );
  // Users retry failed requests themselves, so automatic retries are off.
  runApp(ProviderScope(retry: (_, _) => null, child: const MealMarkApp()));
}
