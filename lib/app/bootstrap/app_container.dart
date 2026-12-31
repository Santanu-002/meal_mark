import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:meal_mark/core/config/env.dart';
import 'package:meal_mark/core/di/core_providers.dart';

/// Creates the providers with what is saved on the device, and restores the
/// sign-in. Works offline.
Future<ProviderContainer> createAppContainer() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  await Supabase.initialize(
    url: Env.supabaseUrl,
    publishableKey: Env.supabasePublishableKey,
  );
  return ProviderContainer(
    // Users retry failed requests themselves, so automatic retries are off.
    retry: (_, _) => null,
    overrides: [sharedPreferencesProvider.overrideWithValue(sharedPreferences)],
  );
}
