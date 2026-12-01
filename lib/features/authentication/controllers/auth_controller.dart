import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/auth_repository.dart';
import '../providers/auth_providers.dart';

class AuthController extends AsyncNotifier<void> {
  AuthRepository get _authRepository {
    return ref.read(authRepositoryProvider);
  }

  @override
  FutureOr<void> build() {}

  Future<void> signIn({required String email, required String password}) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      await _authRepository.signIn(email: email, password: password);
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
    });
  }

  Future<void> signOut() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      await _authRepository.signOut();
    });
  }

  Future<String> getIdToken({bool forceRefresh = false}) {
    return _authRepository.getIdToken(forceRefresh: forceRefresh);
  }
}

final authControllerProvider = AsyncNotifierProvider<AuthController, void>(
  AuthController.new,
);
