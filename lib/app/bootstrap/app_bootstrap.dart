import 'dart:async';
import 'dart:developer';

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
import 'package:meal_mark/features/home/presentation/providers/home_ready_provider.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

/// Prepares the app, one step at a time, behind the native splash screen.
abstract final class AppBootstrap {
  static Future<ProviderContainer> init() async {
    // 1. Keep the splash screen up until [removeSplash].
    final binding = WidgetsFlutterBinding.ensureInitialized();
    FlutterNativeSplash.preserve(widgetsBinding: binding);

    // 2. Load the bundled fonts, and include their license.
    GoogleFonts.config.allowRuntimeFetching = false;
    LicenseRegistry.addLicense(() async* {
      final license = await rootBundle.loadString(AppAssets.fontLicense);
      yield LicenseEntryWithLineBreaks(['Figtree'], license);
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
    // Without it, everything but signing in still works.
    try {
      await GoogleSignIn.instance.initialize(
        serverClientId: Env.googleWebClientId,
      );
    } catch (error, stackTrace) {
      log('Google setup failed', error: error, stackTrace: stackTrace);
    }

    // 6. Create the providers.
    final container = ProviderContainer(
      // Users retry failed requests themselves, so automatic retries are off.
      retry: (_, _) => null,
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
      ],
    );

    // 7. Set up notifications. Without them, everything else still works.
    try {
      await container.read(notificationServiceProvider).init();
    } catch (error, stackTrace) {
      log('Notification setup failed', error: error, stackTrace: stackTrace);
    }

    // 8. Read what is saved for the first screen.
    try {
      await loadFirstScreen(container);
    } catch (_) {
      container.dispose();
      rethrow;
    }

    return container;
  }

  /// The profile and meals decide which screen is first. If it is home, it has
  /// everything it shows. A part that fails to load says so itself.
  static Future<void> loadFirstScreen(ProviderContainer container) async {
    await container.listen(profileProvider.future, (_, _) {}).read();
    await container.listen(mealsProvider.future, (_, _) {}).read();
    // Only a new account has to ask the server, which has a page of its own.
    await container
        .listen(accountOpenerProvider.future, (_, _) {})
        .read()
        .timeout(const Duration(seconds: 1))
        .catchError((_) {});

    final isHomeReady = Completer<void>();
    container.listen(homeReadyProvider, (_, home) {
      if (!home.isLoading && !isHomeReady.isCompleted) isHomeReady.complete();
    }, fireImmediately: true);
    await isHomeReady.future;
  }

  static void removeSplash() => FlutterNativeSplash.remove();
}
