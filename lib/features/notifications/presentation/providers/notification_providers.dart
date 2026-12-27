
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:firebase_auth_training/features/notifications/data/firebase_messaging_service.dart';

final firebaseMessagingServiceProvider =
    Provider<FirebaseMessagingService>((ref) {
  return FirebaseMessagingService();
});

final notificationInitializationProvider = FutureProvider<void>((ref) async {
  final service = ref.watch(firebaseMessagingServiceProvider);
  await service.initialize();
});
