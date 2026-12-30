import 'package:flutter/widgets.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:meal_mark/core/config/env.dart';

/// What startup prepares for the app's `ProviderScope`.
class BootstrapResult {
  const BootstrapResult({required this.sharedPreferences});

  final SharedPreferences sharedPreferences;
}

/// Prepares the app, one step at a time, behind the native splash screen.
abstract final class AppBootstrap {
  static Future<BootstrapResult> init() async {
    // 1. Keep the splash screen up until [removeSplash].
    final binding = WidgetsFlutterBinding.ensureInitialized();
    FlutterNativeSplash.preserve(widgetsBinding: binding);

    // 2. Load what is saved on the device.
    final sharedPreferences = await SharedPreferences.getInstance();

    // 3. Restore the saved sign-in. Works offline.
    await Supabase.initialize(
      url: Env.supabaseUrl,
      publishableKey: Env.supabasePublishableKey,
    );

    // 4. Set up Google sign-in, which allows this only once per run.
    await GoogleSignIn.instance.initialize(
      serverClientId: Env.googleWebClientId,
    );

    return BootstrapResult(sharedPreferences: sharedPreferences);
  }

  static void removeSplash() => FlutterNativeSplash.remove();
}
