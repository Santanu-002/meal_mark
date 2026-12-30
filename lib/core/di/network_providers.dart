import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/core/network/client/dio_client.dart';

final dioClientProvider = Provider<DioClient>((ref) {
  final client = DioClient(ref.watch(supabaseAuthProvider));
  ref.onDispose(client.dio.close);
  return client;
});

/// What data sources use to call the API.
final dioProvider = Provider<Dio>((ref) => ref.watch(dioClientProvider).dio);
