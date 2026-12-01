import 'package:firebase_auth_training/core/network/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

final httpClientProvider = Provider<http.Client>((ref) {
  final client = http.Client();

  ref.onDispose(() {
    client.close();
  });

  return client;
});

final apiClientProvider = Provider<ApiClient>((ref) {
  final client = ref.watch(httpClientProvider);

  return ApiClient(client);
});
