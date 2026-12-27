import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/error_mapper.dart';
import '../providers/auth_providers.dart';
import '../screens/auth_gate.dart';
import 'home_page.dart';
import 'login_page.dart';

/// Connects auth state stream to the root screen (Login or Home).
class AuthGatePage extends ConsumerWidget {
  const AuthGatePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    return AuthGate(
      isLoading: authState.isLoading,
      errorMessage: authState.hasError
          ? ErrorMapper.message(authState.error)
          : null,
      child: authState.value == null ? const LoginPage() : const HomePage(),
    );
  }
}
