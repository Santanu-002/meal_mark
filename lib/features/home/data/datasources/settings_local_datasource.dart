import 'package:package_info_plus/package_info_plus.dart';

import 'package:meal_mark/core/services/preferences/app_preferences.dart';
import 'package:meal_mark/features/home/domain/entities/banner_closing.dart';
import 'package:meal_mark/features/home/domain/entities/home_notice.dart';
import 'package:meal_mark/features/home/domain/entities/settings_banner.dart';

/// Reads the version of the app, and keeps which banners were closed.
class SettingsLocalDataSource {
  const SettingsLocalDataSource(this._preferences, this._loadPackageInfo);

  final AppPreferences _preferences;
  final Future<PackageInfo> Function() _loadPackageInfo;

  Future<String> getVersion() async => (await _loadPackageInfo()).version;

  int get launch => _preferences.launches;

  Future<void> countLaunch() => _preferences.setLaunches(launch + 1);

  BannerClosing? closingOf(SettingsBanner banner) => _closingOf(banner.name);

  Future<void> saveClosing(SettingsBanner banner, BannerClosing closing) =>
      _saveClosing(banner.name, closing);

  BannerClosing? closingOfNotice(HomeNotice notice) => _closingOf(notice.key);

  Future<void> saveNoticeClosing(HomeNotice notice, BannerClosing closing) =>
      _saveClosing(notice.key, closing);

  BannerClosing? _closingOf(String key) =>
      switch (_preferences.bannerClosing(key)) {
        (:final at, :final launch) => BannerClosing(at: at, launch: launch),
        null => null,
      };

  Future<void> _saveClosing(String key, BannerClosing closing) => _preferences
      .setBannerClosing(key, at: closing.at, launch: closing.launch);
}
