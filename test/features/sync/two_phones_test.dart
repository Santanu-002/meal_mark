import 'dart:io';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_remote_datasource.dart';

import 'fake_sync_server.dart';
import 'phone.dart';
import 'random_changes.dart';

/// Such as http://127.0.0.1:8055, where `tests.local_server` of the backend
/// runs.
const _server = String.fromEnvironment('SYNC_SERVER');

/// Enough for the real server, which is slower.
const _serverSeeds = 10;

/// Whatever two phones do, and however often the connection fails, both end up
/// with the same.
void main() {
  for (var seed = 0; seed < 25; seed++) {
    test('two phones end up the same, seed $seed', () async {
      final random = Random(seed);
      final server = FakeSyncServer()..pageSize = 1 + random.nextInt(40);

      await _expectSameAfterChanges(
        random,
        server,
        setFailing: (isFailing) =>
            server.before = server.after = isFailing ? _failing(random) : null,
      );
    });

    if (seed >= _serverSeeds) continue;
    test(
      'and with the real server, seed $seed',
      skip: _server.isEmpty ? 'needs SYNC_SERVER' : null,
      () async {
        // Tests may not use the network otherwise.
        HttpOverrides.global = null;
        final random = Random(seed);
        final dio = Dio(BaseOptions(baseUrl: _server));
        final response = await dio.post<String>('/test/users');
        final userId = response.data!.replaceAll('"', '');
        addTearDown(() => dio.delete<void>('/test/users/$userId'));
        dio.options.headers['Authorization'] = 'Bearer $userId';
        var isFailing = false;
        dio.interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) => isFailing && _fails(random)
                ? handler.reject(_noConnection(options))
                : handler.next(options),
            // The server has done it, but the phone does not know.
            onResponse: (response, handler) => isFailing && _fails(random)
                ? handler.reject(_noConnection(response.requestOptions))
                : handler.next(response),
          ),
        );

        await _expectSameAfterChanges(
          random,
          SyncRemoteDataSource(dio, formatVersion: 9),
          setFailing: (value) => isFailing = value,
        );
      },
    );
  }
}

bool _fails(Random random) => random.nextInt(4) == 0;

Future<void> Function(String request) _failing(Random random) => (_) async {
  if (_fails(random)) throw const NetworkException();
};

DioException _noConnection(RequestOptions options) =>
    DioException.connectionError(requestOptions: options, reason: 'Test');

Future<void> _expectSameAfterChanges(
  Random random,
  SyncRemoteDataSource server, {
  required void Function(bool isFailing) setFailing,
}) async {
  final phones = [await Phone.create(server), await Phone.create(server)];
  final changes = [
    for (final (index, phone) in phones.indexed)
      RandomChanges(phone, random, name: '$index'),
  ];
  for (final phone in phones) {
    addTearDown(phone.database.close);
    await phone.sync.saveSettings(asha, isOn: true);
  }
  setFailing(true);
  await changes.first.addBasics();
  await phones.first.syncNow();

  for (var i = 0; i < 60; i++) {
    final index = random.nextInt(2);
    random.nextInt(4) == 0
        ? await phones[index].syncNow()
        : await changes[index].makeOne();
  }

  setFailing(false);
  for (final phone in [...phones, ...phones]) {
    expect(await phone.syncNow(), right<AppFailure, Unit>(unit));
  }

  final contents = await phones.first.contents();
  expect(contents, await phones.last.contents());
  expect(contents['meals'], isNotEmpty);
  expect(await phones.first.waiting(), 0);
  expect(await phones.last.waiting(), 0);
}
