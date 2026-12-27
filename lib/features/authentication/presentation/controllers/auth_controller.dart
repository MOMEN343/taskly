import 'dart:async';

import 'package:firebase_auth_training/features/analytics/data/firebase_analytics_service.dart';
import 'package:firebase_auth_training/features/analytics/presentation/providers/analytics_providers.dart';
import 'package:firebase_auth_training/features/authentication/data/auth_repository.dart';
import 'package:firebase_auth_training/features/authentication/presentation/providers/auth_providers.dart';
import 'package:firebase_auth_training/features/tasks/presentation/providers/tasks_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthController extends AsyncNotifier<void> {
  AuthRepository get _authRepository {
    return ref.read(authRepositoryProvider);
  }

  FirebaseAnalyticsService get _analyticsService {
    return ref.read(firebaseAnalyticsServiceProvider);
  }

  @override
  FutureOr<void> build() {}

  Future<void> signIn({required String email, required String password}) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      await _authRepository.signIn(email: email, password: password);

      try {
        await _analyticsService.logLogin();
      } catch (_) {
        // Analytics failure should not affect authentication.
      }
    });
  }

  Future<void> signUp({
    required String email,
    required String password,
    String? name,
  }) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      await _authRepository.signUp(
        email: email,
        password: password,
        name: name,
      );

      try {
        await _analyticsService.logSignUp();
      } catch (_) {
        // Analytics failure should not affect authentication.
      }
    });
  }

  /// Signs out and clears all in-memory user-scoped providers so no previous
  /// session data can leak to the next user.
  Future<void> signOut() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      try {
        await _authRepository.signOut();
      } finally {
        // Clear user providers whenever Firebase Auth actually signed out,
        // even if local cache clearing threw afterwards.
        if (_authRepository.currentUser == null) {
          _clearUserSessionProviders();
        }
      }
    });
  }

  void _clearUserSessionProviders() {
    ref.invalidate(tasksStreamProvider);
    ref.invalidate(taskFilterProvider);
    ref.invalidate(filteredTasksProvider);
    ref.invalidate(taskFilterCountsProvider);
    ref.invalidate(taskSummaryProvider);
    ref.invalidate(tasksControllerProvider);
  }

  Future<String> getIdToken({bool forceRefresh = false}) {
    return _authRepository.getIdToken(forceRefresh: forceRefresh);
  }

  Future<void> sendPasswordResetEmail(String email) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(
      () => _authRepository.sendPasswordResetEmail(email),
    );
  }
}

final authControllerProvider = AsyncNotifierProvider<AuthController, void>(
  AuthController.new,
);
