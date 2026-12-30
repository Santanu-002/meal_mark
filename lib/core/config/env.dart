/// Build-time settings. Override any of them with `--dart-define=NAME=value`.
/// These are public values; never put secrets in the app.
abstract final class Env {
  static const apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://mealmark-bakend.fastapicloud.dev',
  );

  static const supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://uydpagyckcxhjamrzica.supabase.co',
  );

  static const supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
    defaultValue: 'sb_publishable_chRUjQb0yT7FXFDUWmppTg_2Ra17dhr',
  );

  static const googleWebClientId = String.fromEnvironment(
    'GOOGLE_WEB_CLIENT_ID',
    defaultValue: '92936491521-hjfusabvos8q6bbdik3282lou4kc1h6q.apps.googleusercontent.com',
  );
}
