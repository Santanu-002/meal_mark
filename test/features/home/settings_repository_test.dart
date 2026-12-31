import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/core/services/preferences/app_preferences.dart';
import 'package:meal_mark/features/home/data/datasources/settings_local_datasource.dart';
import 'package:meal_mark/features/home/data/repositories/settings_repository_impl.dart';
import 'package:meal_mark/features/home/domain/entities/banner_closing.dart';
import 'package:meal_mark/features/home/domain/entities/home_notice.dart';
import 'package:meal_mark/features/home/domain/entities/settings_banner.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<SettingsRepositoryImpl> open({
    Future<PackageInfo> Function()? loadPackageInfo,
  }) async => SettingsRepositoryImpl(
    SettingsLocalDataSource(
      AppPreferences(await SharedPreferences.getInstance()),
      loadPackageInfo ??
          () async => PackageInfo(
            appName: 'Meal Mark',
            packageName: 'com.mealmark.app',
            version: '1.2.3',
            buildNumber: '45',
          ),
    ),
  );

  test('gives the version without the build number', () async {
    final repository = await open();
    expect(await repository.getVersion(), right<AppFailure, String>('1.2.3'));
  });

  test('fails if the phone does not tell the version', () async {
    final repository = await open(loadPackageInfo: () => throw StateError(''));
    expect((await repository.getVersion()).isLeft(), isTrue);
  });

  test('counts every launch', () async {
    expect((await open()).launch, 0);
    await (await open()).countLaunch();
    await (await open()).countLaunch();
    expect((await open()).launch, 2);
  });

  test('remembers when each banner was closed', () async {
    final closing = BannerClosing(at: DateTime(2026, 12, 31, 22), launch: 5);
    await (await open()).saveClosing(SettingsBanner.signIn, closing);

    final repository = await open();
    expect(repository.closingOf(SettingsBanner.signIn), closing);
    expect(repository.closingOf(SettingsBanner.notifications), isNull);
  });

  test('keeps the notices on home apart from the banners', () async {
    final closing = BannerClosing(at: DateTime(2026, 12, 31, 22), launch: 5);
    await (await open()).saveNoticeClosing(HomeNotice.syncOffer, closing);

    final repository = await open();
    expect(repository.closingOfNotice(HomeNotice.syncOffer), closing);
    expect(repository.closingOfNotice(HomeNotice.gap), isNull);
    expect(repository.closingOf(SettingsBanner.sync), isNull);
  });
}
