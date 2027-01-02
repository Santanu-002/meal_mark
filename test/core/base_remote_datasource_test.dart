import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/common/mixins/base_remote_datasource.dart';
import 'package:meal_mark/core/error/app_exception.dart';

class _Source with BaseRemoteDataSource {}

void main() {
  Future<void> fail(Object? cause, [DioExceptionType? type]) =>
      _Source().performApiCall(
        request: () async => throw DioException(
          requestOptions: RequestOptions(),
          type: type ?? DioExceptionType.unknown,
          error: cause,
        ),
        fromData: (_) {},
      );

  test('a connection that breaks can be tried again later', () async {
    await expectLater(
      fail(const HttpException('Connection closed')),
      throwsA(isA<NetworkException>()),
    );
    await expectLater(
      fail(null, DioExceptionType.receiveTimeout),
      throwsA(isA<NetworkException>()),
    );
  });

  test('a mistake in the app is no connection problem', () async {
    await expectLater(
      fail(const FormatException('Not JSON')),
      throwsA(isA<UnknownException>()),
    );
  });
}
