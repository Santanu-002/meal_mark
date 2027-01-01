import 'package:flutter/services.dart';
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
import 'package:meal_mark/features/home/domain/entities/project_link.dart';
import 'package:meal_mark/features/home/domain/entities/settings_banner.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<SettingsRepositoryImpl> open({
    Future<PackageInfo> Function()? loadPackageInfo,
    Future<bool> Function(Uri link)? openLink,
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
      openLink ?? (_) async => true,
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

  test('opens a page of the project', () async {
    Uri? opened;
    final repository = await open(
      openLink: (link) async {
        opened = link;
        return true;
      },
    );
    expect((await repository.openLink(ProjectLink.repository)).isRight(), true);
    expect('$opened', ProjectLink.repository.url);
  });

  test('says so if a page cannot be opened', () async {
    const message = 'Could not open the page. Please try again.';
    for (final openLink in <Future<bool> Function(Uri)>[
      (_) async => false,
      (_) => throw PlatformException(code: 'ACTIVITY_NOT_FOUND'),
    ]) {
      final repository = await open(openLink: openLink);
      final result = await repository.openLink(ProjectLink.newIssue);
      expect(result.getLeft().toNullable()?.message, message);
    }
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
