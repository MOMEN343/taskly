import 'package:firebase_analytics/firebase_analytics.dart';

class FirebaseAnalyticsService {
  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  Future<void> logLogin() async {
    await _analytics.logLogin(loginMethod: 'email');
  }

  Future<void> logSignUp() async {
    await _analytics.logSignUp(signUpMethod: 'email');
  }

  Future<void> logTaskCreated() async {
    await _analytics.logEvent(name: 'task_created');
  }

  Future<void> logTaskCompleted() async {
    await _analytics.logEvent(name: 'task_completed');
  }

  Future<void> logTaskDeleted() async {
    await _analytics.logEvent(name: 'task_deleted');
  }
}