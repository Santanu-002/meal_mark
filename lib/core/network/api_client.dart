import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:meal_mark/core/error/app_exception.dart';

typedef Json = Map<String, dynamic>;

/// Calls the Meal Mark API and unwraps its `data` and `error` responses.
class ApiClient {
  ApiClient({
    required this._client,
    required this._baseUrl,
    required this._accessToken,
  });

  static const _timeout = Duration(seconds: 15);

  final http.Client _client;
  final String _baseUrl;
  final String? Function() _accessToken;

  Future<T> get<T>(String path, T Function(Json json) fromJson) =>
      _send('GET', path, fromJson);

  Future<T> _send<T>(
    String method,
    String path,
    T Function(Json json) fromJson,
  ) async {
    final request = http.Request(method, Uri.parse('$_baseUrl/api/v1$path'));
    if (_accessToken() case final token?) {
      request.headers['Authorization'] = 'Bearer $token';
    }
    return fromJson(_unwrap(await _execute(request)));
  }

  Future<http.Response> _execute(http.Request request) async {
    try {
      return await _client
          .send(request)
          .then(http.Response.fromStream)
          .timeout(_timeout);
    } on http.ClientException {
      throw const AppException.network();
    } on TimeoutException {
      throw const AppException.network();
    }
  }

  Json _unwrap(http.Response response) => switch (_decode(response)) {
    {'data': final Json data} => data,
    {'error': {'message': final String message}} => throw AppException(message),
    _ => throw const AppException.unexpected(),
  };

  Object? _decode(http.Response response) {
    try {
      return jsonDecode(utf8.decode(response.bodyBytes));
    } on FormatException {
      return null;
    }
  }
}
