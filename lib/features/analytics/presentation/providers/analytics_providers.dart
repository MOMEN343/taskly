import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:firebase_auth_training/features/analytics/data/firebase_analytics_service.dart';

final firebaseAnalyticsServiceProvider =
    Provider<FirebaseAnalyticsService>((ref) {
  return FirebaseAnalyticsService();
});