import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/services/preferences/app_preferences.dart';
import 'package:meal_mark/features/home/constants/home_strings.dart';
import 'package:meal_mark/features/home/domain/entities/banner_closing.dart';
import 'package:meal_mark/features/home/domain/entities/home_notice.dart';
import 'package:meal_mark/features/home/domain/entities/project_link.dart';
import 'package:meal_mark/features/home/domain/entities/settings_banner.dart';

/// Reads the version of the app, opens its web pages, and keeps which banners
/// were closed.
class SettingsLocalDataSource {
  const SettingsLocalDataSource(
    this._preferences,
    this._loadPackageInfo,
    this._openLink,
  );

  final AppPreferences _preferences;
  final Future<PackageInfo> Function() _loadPackageInfo;
  final Future<bool> Function(Uri link) _openLink;

  Future<String> getVersion() async => (await _loadPackageInfo()).version;

  Future<void> openLink(ProjectLink link) async {
    try {
      if (await _openLink(Uri.parse(link.url))) return;
    } on PlatformException {
      // Such as on a phone without a browser.
    }
    throw const UnknownException(HomeStrings.linkFailed);
  }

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
