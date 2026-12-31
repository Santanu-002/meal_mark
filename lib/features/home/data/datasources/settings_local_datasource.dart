import 'package:package_info_plus/package_info_plus.dart';

import 'package:meal_mark/core/services/preferences/app_preferences.dart';
import 'package:meal_mark/features/home/domain/entities/banner_closing.dart';
import 'package:meal_mark/features/home/domain/entities/settings_banner.dart';

/// Reads the version of the app, and keeps which banners were closed.
class SettingsLocalDataSource {
  const SettingsLocalDataSource(this._preferences, this._loadPackageInfo);

  final AppPreferences _preferences;
  final Future<PackageInfo> Function() _loadPackageInfo;

  Future<String> getVersion() async => (await _loadPackageInfo()).version;

  int get launch => _preferences.launches;

  Future<void> countLaunch() => _preferences.setLaunches(launch + 1);

  BannerClosing? closingOf(SettingsBanner banner) =>
      switch (_preferences.bannerClosing(banner.name)) {
        (:final at, :final launch) => BannerClosing(at: at, launch: launch),
        null => null,
      };

  Future<void> saveClosing(SettingsBanner banner, BannerClosing closing) =>
      _preferences.setBannerClosing(
        banner.name,
        at: closing.at,
        launch: closing.launch,
      );
}
