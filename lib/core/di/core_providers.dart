import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:image_picker/image_picker.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:workmanager/workmanager.dart';

import 'package:meal_mark/core/config/env.dart';
import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/services/background/background_service.dart';
import 'package:meal_mark/core/services/connection/connection_service.dart';
import 'package:meal_mark/core/services/notifications/notification_service.dart';
import 'package:meal_mark/core/services/preferences/app_preferences.dart';

// Services. Only data sources may use them.

/// Overridden at startup by `createAppContainer`.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in the container.',
  ),
);

final appPreferencesProvider = Provider<AppPreferences>(
  (ref) => AppPreferences(ref.watch(sharedPreferencesProvider)),
);

/// Reads what the phone knows of the app, such as its version.
final packageInfoLoaderProvider = Provider<Future<PackageInfo> Function()>(
  (ref) => PackageInfo.fromPlatform,
);

/// Opens a web page outside the app. Returns whether that worked.
final linkOpenerProvider = Provider<Future<bool> Function(Uri link)>(
  (ref) =>
      (link) => launchUrl(link, mode: LaunchMode.externalApplication),
);

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

/// Set up at startup by `AppBootstrap`.
final backgroundServiceProvider = Provider<BackgroundService>(
  (ref) => BackgroundService(Workmanager()),
);

/// Set up at startup by `AppBootstrap`.
final notificationServiceProvider = Provider<NotificationService>(
  (ref) => NotificationService(FlutterLocalNotificationsPlugin()),
);

final connectionServiceProvider = Provider<ConnectionService>(
  (ref) => ConnectionService(Uri.parse(Env.supabaseUrl).host),
);

final supabaseAuthProvider = Provider<GoTrueClient>(
  (ref) => Supabase.instance.client.auth,
);

final supabaseStorageProvider = Provider<SupabaseStorageClient>(
  (ref) => Supabase.instance.client.storage,
);

final imagePickerProvider = Provider<ImagePicker>((ref) => ImagePicker());

final googleSignInProvider = Provider<GoogleSignIn>(
  (ref) => GoogleSignIn.instance,
);
