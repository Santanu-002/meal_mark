import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/home/data/datasources/settings_local_datasource.dart';
import 'package:meal_mark/features/home/domain/entities/banner_closing.dart';
import 'package:meal_mark/features/home/domain/entities/home_notice.dart';
import 'package:meal_mark/features/home/domain/entities/project_link.dart';
import 'package:meal_mark/features/home/domain/entities/settings_banner.dart';
import 'package:meal_mark/features/home/domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  const SettingsRepositoryImpl(this._local);

  final SettingsLocalDataSource _local;

  @override
  Future<Result<String>> getVersion() => runCatching(_local.getVersion);

  @override
  Future<Result<Unit>> openLink(ProjectLink link) =>
      runCatchingUnit(() => _local.openLink(link));

  @override
  int get launch => _local.launch;

  @override
  Future<void> countLaunch() => _local.countLaunch();

  @override
  BannerClosing? closingOf(SettingsBanner banner) => _local.closingOf(banner);

  @override
  Future<void> saveClosing(SettingsBanner banner, BannerClosing closing) =>
      _local.saveClosing(banner, closing);

  @override
  BannerClosing? closingOfNotice(HomeNotice notice) =>
      _local.closingOfNotice(notice);

  @override
  Future<void> saveNoticeClosing(HomeNotice notice, BannerClosing closing) =>
      _local.saveNoticeClosing(notice, closing);
}
