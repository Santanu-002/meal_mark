import 'package:dio/dio.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Adds the access token to requests, first refreshing it if it has expired.
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor(this._auth);

  final GoTrueClient _auth;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      if (_auth.currentSession?.isExpired ?? false) {
        await _auth.refreshSession();
      }
    } on AuthException catch (error) {
      return handler.reject(
        DioException.connectionError(
          requestOptions: options,
          reason: 'Could not refresh the session',
          error: error,
        ),
      );
    }
    if (_auth.currentSession?.accessToken case final token?) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}
