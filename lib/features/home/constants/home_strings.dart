import 'package:meal_mark/features/home/domain/entities/settings_banner.dart';

/// Text for the home feature.
abstract final class HomeStrings {
  static const settings = 'Settings';
  static const yourMeals = 'Your meals';
  static const preferences = 'Preferences';
  static const account = 'Account';

  static const turnOnNotifications = 'Turn on notifications';

  static String bannerTitleOf(SettingsBanner banner) => switch (banner) {
    SettingsBanner.signIn => 'Back up your meals',
    SettingsBanner.notifications => 'Know when your meals are marked',
  };

  static String bannerMessageOf(SettingsBanner banner) => switch (banner) {
    SettingsBanner.signIn =>
      'Sign in to keep your meals and payments safe in your account, and to '
          'use them on another phone.',
    SettingsBanner.notifications =>
      'Get a notification each time, so you can change it if you didn’t eat.',
  };

  static String versionOf(String version) => 'Version $version';
}
