import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:meal_mark/core/config/env.dart';
import 'package:meal_mark/core/constants/app_assets.dart';
import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/core/theme/app_text_theme.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';

/// Prepares the app, one step at a time, behind the native splash screen.
abstract final class AppBootstrap {
  static Future<ProviderContainer> init() async {
    // 1. Keep the splash screen up until [removeSplash].
    final binding = WidgetsFlutterBinding.ensureInitialized();
    FlutterNativeSplash.preserve(widgetsBinding: binding);

    // 2. Load the bundled fonts, and include their licenses.
    GoogleFonts.config.allowRuntimeFetching = false;
    LicenseRegistry.addLicense(() async* {
      for (final MapEntry(key: font, value: path)
          in AppAssets.fontLicenses.entries) {
        yield LicenseEntryWithLineBreaks([
          font,
        ], await rootBundle.loadString(path));
      }
    });
    await GoogleFonts.pendingFonts([AppTextTheme.textTheme]);

    // 3. Load what is saved on the device.
    final sharedPreferences = await SharedPreferences.getInstance();

    // 4. Restore the saved sign-in. Works offline.
    await Supabase.initialize(
      url: Env.supabaseUrl,
      publishableKey: Env.supabasePublishableKey,
    );

    // 5. Set up Google sign-in, which allows this only once per run.
    await GoogleSignIn.instance.initialize(
      serverClientId: Env.googleWebClientId,
    );

    // 6. Create the providers.
    final container = ProviderContainer(
      // Users retry failed requests themselves, so automatic retries are off.
      retry: (_, _) => null,
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
      ],
    );

    // 7. Read the saved profile, which decides the first screen.
    await container.listen(profileProvider.future, (_, _) {}).read();

    return container;
  }

  static void removeSplash() => FlutterNativeSplash.remove();
}
