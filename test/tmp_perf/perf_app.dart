// ignore_for_file: type=lint
import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' show Variable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/database/sync/sync_table.dart';
import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/domain/repositories/auth_repository.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_di_providers.dart';
import 'package:meal_mark/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_di_providers.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_account_local_datasource.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_remote_datasource.dart';
import 'package:meal_mark/features/sync/data/models/sync_row_models.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_di_providers.dart';

import '../app/fake_background_service.dart';
import '../app/fake_notification_service.dart';
import '../features/profile/fake_picture_server.dart';
import 'perf.dart';

class PerfAuth implements AuthRepository {
  PerfAuth([this.session = const SignedIn(owner)]);
  @override
  UserSession session;
  final changes = StreamController<UserSession>.broadcast();
  @override
  Stream<UserSession> watchSession() => changes.stream;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class PerfProfiles implements ProfileRemoteDataSource {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      Future<Never>.error(const NetworkException());
}

/// Answers in JSON, page by page, as the server does.
class PerfServer implements SyncRemoteDataSource {
  List<Map<String, Object?>> rows = [];
  var revision = 0;
  var exists = true;
  final requests = <String>[];
  @override
  int get formatVersion => 10;

  /// What the server would have for all of [db].
  Future<void> fill(AppDatabase db) async {
    for (final table in db.syncTables) {
      final states = {
        for (final row
            in (await db
                .customSelect(
                  'SELECT * FROM sync_rows WHERE kind = ?',
                  variables: [Variable(table.kind)],
                )
                .get()))
          row.data['key']: row.data,
      };
      final key = table.keySqlFor('t');
      for (final row
          in await db
              .customSelect(
                'SELECT $key AS k, ${table.dataColumns.join(', ')} FROM ${table.kind} t',
              )
              .get()) {
        final data = {...row.data}..remove('k');
        final state = states[row.data['k']]!;
        rows.add({
          'kind': table.kind,
          'key': row.data['k'],
          'data': data,
          'is_automatic': state['is_automatic'] == 1,
          'changed_at': DateTime.fromMillisecondsSinceEpoch(
            state['changed_at'] as int,
            isUtc: true,
          ).toIso8601String(),
          'revision': state['revision'],
        });
      }
    }
    rows.sort((a, b) => (a['revision'] as int).compareTo(b['revision'] as int));
    revision = rows.last['revision'] as int;
  }

  @override
  Future<void> start({required Future<void> cancelled}) async {
    requests.add('start');
    exists = true;
  }

  /// Not counted, as Dio decodes them in another isolate.
  final json = Stopwatch();

  @override
  Future<ChangesPageModel> pull(
    int revision, {
    required Future<void> cancelled,
  }) async {
    requests.add('pull');
    if (!exists) throw const NotFoundException('Not found');
    final news = rows
        .where((row) => (row['revision'] as int) > revision)
        .take(501)
        .toList();
    json.start();
    final decoded = jsonDecode(
      jsonEncode({
        'rows': news.take(500).toList(),
        'has_more': news.length > 500,
        'revision': this.revision,
      }),
    ) as Map<String, dynamic>;
    json.stop();
    return ChangesPageModel.fromJson(decoded);
  }

  @override
  Future<List<SyncedRowModel>> push(
    List<SyncChangeModel> changes, {
    required Future<void> cancelled,
  }) async {
    requests.add('push');
    final sent = [for (final change in changes) change.toJson()];
    json.start();
    final decoded = jsonDecode(
      jsonEncode({
        'rows': [
          for (final change in sent)
            {
              'kind': change['kind'],
              'key': change['key'],
              'data': change['data'],
              'is_automatic': change['is_automatic'],
              'changed_at': change['changed_at'],
              'revision': ++this.revision,
            },
        ],
      }),
    ) as Map<String, dynamic>;
    json.stop();
    return ChangesPageModel.fromJson(decoded).rows;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class PerfApp {
  PerfApp(
    this.db, {
    PerfServer? server,
    UserSession session = const SignedIn(owner),
  }) : server = server ?? PerfServer(),
       auth = PerfAuth(session);
  final AppDatabase db;
  final PerfServer server;
  final PerfAuth auth;
  final pictures = FakePictureServer();
  final phone = FakeNotificationService();
  final background = FakeBackgroundService();

  Future<ProviderContainer> container({
    List<Override> more = const [],
    List<ProviderObserver> observers = const [],
  }) async {
    PackageInfo.setMockInitialValues(
      appName: 'Meal Mark',
      packageName: 'com.mealmark.app',
      version: '1.2.3',
      buildNumber: '45',
      buildSignature: '',
    );
    SharedPreferences.setMockInitialValues({
      'account_opened_$owner': true,
      'meal_settings_$owner': '{"view":"month","colors":"vendor","has_chosen_marking":true,"has_chosen_payments":true}',
    });
    return ProviderContainer(
      retry: (_, _) => null,
      observers: observers,
      overrides: [
        authRepositoryProvider.overrideWithValue(auth),
        profileRemoteDataSourceProvider.overrideWithValue(PerfProfiles()),
        pictureRemoteDataSourceProvider.overrideWithValue(pictures),
        appDatabaseProvider.overrideWithValue(db),
        backgroundServiceProvider.overrideWithValue(background),
        notificationServiceProvider.overrideWithValue(phone),
        syncRemoteDataSourceProvider.overrideWithValue(server),
        sharedPreferencesProvider.overrideWithValue(
          await SharedPreferences.getInstance(),
        ),
        ...more,
      ],
    );
  }
}

final syncAccountForPerf = Provider<SyncAccountLocalDataSource>(
  (ref) => SyncAccountLocalDataSource(
    ref.watch(appDatabaseProvider),
    ref.watch(appPreferencesProvider),
  ),
);

final sharedForPerf = Provider<SharedPreferences>(
  (ref) => ref.watch(sharedPreferencesProvider),
);
