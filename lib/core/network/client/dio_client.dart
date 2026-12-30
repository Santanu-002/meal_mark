import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show GoTrueClient;

import 'package:meal_mark/core/network/api/api_endpoints.dart';
import 'package:meal_mark/core/network/interceptors/auth_interceptor.dart';

/// Builds the shared [Dio] with timeouts, sign-in headers and debug logging.
class DioClient {
  DioClient(GoTrueClient auth)
    : dio = Dio(
        BaseOptions(
          baseUrl: ApiEndpoints.baseUrl,
          connectTimeout: _timeout,
          sendTimeout: _timeout,
          receiveTimeout: _timeout,
          contentType: Headers.jsonContentType,
        ),
      ) {
    dio.interceptors.addAll([
      AuthInterceptor(auth),
      if (kDebugMode) LogInterceptor(requestHeader: false),
    ]);
  }

  static const _timeout = Duration(seconds: 15);

  final Dio dio;
}
