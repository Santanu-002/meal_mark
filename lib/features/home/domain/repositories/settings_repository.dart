import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/home/domain/entities/banner_closing.dart';
import 'package:meal_mark/features/home/domain/entities/home_notice.dart';
import 'package:meal_mark/features/home/domain/entities/project_link.dart';
import 'package:meal_mark/features/home/domain/entities/settings_banner.dart';

/// What the settings page shows of the app, and remembers on this device.
abstract interface class SettingsRepository {
  /// Such as 1.0.0, without the build number.
  Future<Result<String>> getVersion();

  /// Opens [link] outside the app.
  Future<Result<Unit>> openLink(ProjectLink link);

  /// How many times the app was opened, with this one.
  int get launch;

  Future<void> countLaunch();

  /// The last time the user closed [banner], if ever.
  BannerClosing? closingOf(SettingsBanner banner);

  Future<void> saveClosing(SettingsBanner banner, BannerClosing closing);

  /// The last time the user closed [notice], if ever.
  BannerClosing? closingOfNotice(HomeNotice notice);

  Future<void> saveNoticeClosing(HomeNotice notice, BannerClosing closing);
}
