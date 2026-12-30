import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';

class FakeAdapter implements HttpClientAdapter {
  FakeAdapter(this.respond);

  final ResponseBody Function() respond;
  late RequestOptions request;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    request = options;
    return respond();
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody json(Object body, int status) => ResponseBody.fromString(
  jsonEncode(body),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

void main() {
  (ProfileRemoteDataSource, FakeAdapter) build(
    ResponseBody Function() respond,
  ) {
    final adapter = FakeAdapter(respond);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test'))
      ..httpClientAdapter = adapter;
    return (ProfileRemoteDataSource(dio), adapter);
  }

  test('reads a profile from the response data', () async {
    final (source, _) = build(
      () => json({
        'data': {'id': '1', 'email': 'asha@example.com', 'display_name': null},
      }, 200),
    );

    expect(
      await source.getProfile(),
      const Profile(id: '1', email: 'asha@example.com'),
    );
  });

  test('sends the new name', () async {
    final (source, adapter) = build(
      () => json({
        'data': {'id': '1', 'display_name': 'Ash'},
      }, 200),
    );

    await source.saveName('Ash');

    expect(adapter.request.method, 'PUT');
    expect(adapter.request.uri.toString(), 'https://api.test/api/v1/me');
    expect(adapter.request.data, {'display_name': 'Ash'});
  });

  final failures = <String, (ResponseBody Function(), Matcher)>{
    'an API error': (
      () => json({
        'error': {'message': 'Please sign in'},
      }, 401),
      isA<UnauthorizedException>().having(
        (e) => e.message,
        'message',
        'Please sign in',
      ),
    ),
    'a response that is not from the API': (
      () => ResponseBody.fromString('<html>', 502),
      isA<ServerException>().having((e) => e.statusCode, 'status', 502),
    ),
    'data of the wrong shape': (
      () => json({'data': []}, 200),
      isA<UnknownException>(),
    ),
    'a lost connection': (
      () => throw DioException.connectionError(
        requestOptions: RequestOptions(),
        reason: 'offline',
      ),
      isA<NetworkException>(),
    ),
  };

  for (final MapEntry(key: name, value: (respond, exception))
      in failures.entries) {
    test('turns $name into a typed exception', () {
      expect(build(respond).$1.getProfile(), throwsA(exception));
    });
  }
}
