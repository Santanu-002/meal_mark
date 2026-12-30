import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:meal_mark/core/config/env.dart';
import 'package:meal_mark/core/network/api_client.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final supabaseAuthProvider = Provider<GoTrueClient>(
  (ref) => Supabase.instance.client.auth,
);

final apiClientProvider = Provider<ApiClient>((ref) {
  final auth = ref.watch(supabaseAuthProvider);
  final client = http.Client();
  ref.onDispose(client.close);
  return ApiClient(
    client: client,
    baseUrl: Env.apiBaseUrl,
    accessToken: () => auth.currentSession?.accessToken,
  );
});
