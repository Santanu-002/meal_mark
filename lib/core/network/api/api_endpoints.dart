import 'package:meal_mark/core/config/env.dart';

/// Where the API lives, and the path of each endpoint.
abstract final class ApiEndpoints {
  static const baseUrl = Env.apiBaseUrl;

  static const me = '/api/v1/me';
  static const sync = '/api/v1/sync';
  static const syncChanges = '$sync/changes';
}
