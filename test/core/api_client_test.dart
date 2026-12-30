import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/network/api_client.dart';

ApiClient apiClient(MockClientHandler handler, {String? token}) => ApiClient(
  client: MockClient(handler),
  baseUrl: 'https://api.test',
  accessToken: () => token,
);

Matcher throwsMessage(String message) => throwsA(
  isA<AppException>().having((error) => error.message, 'message', message),
);

void main() {
  Future<String> getName(ApiClient api) =>
      api.get('/me', (json) => json['name'] as String);

  test('unwraps data and sends the access token', () async {
    late http.Request sent;
    final api = apiClient((request) async {
      sent = request;
      return http.Response('{"data": {"name": "Asha"}}', 200);
    }, token: 'token');

    expect(await getName(api), 'Asha');
    expect(sent.url.toString(), 'https://api.test/api/v1/me');
    expect(sent.headers['Authorization'], 'Bearer token');
  });

  test('throws the message from an API error', () {
    final api = apiClient(
      (_) async => http.Response('{"error": {"message": "Signed out"}}', 401),
    );

    expect(getName(api), throwsMessage('Signed out'));
  });

  test('hides responses that are not from the API', () {
    final api = apiClient((_) async => http.Response('<html>', 502));

    expect(
      getName(api),
      throwsMessage(const AppException.unexpected().message),
    );
  });

  test('reports connection failures', () {
    final api = apiClient((_) => throw http.ClientException('offline'));

    expect(getName(api), throwsMessage(const AppException.network().message));
  });
}
