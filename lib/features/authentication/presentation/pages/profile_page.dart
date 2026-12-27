import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/auth_controller.dart';
import '../controllers/profile_controller.dart';
import '../providers/auth_providers.dart';
import '../screens/profile_screen.dart';

/// Connects auth providers and sign-out action to [ProfileScreen] via [ProfileController].
class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  static const _controller = ProfileController();

  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.error,
        ),
      );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(authControllerProvider, (previous, next) {
      if (ModalRoute.of(context)?.isCurrent != true) return;
      if (next.hasError && !next.isLoading) {
        _showError(context, ErrorMapper.message(next.error));
      }
    });

    final authState = ref.watch(authStateProvider);
    final authActionState = ref.watch(authControllerProvider);

    return ProfileScreen(
      data: _controller.buildViewData(
        authState: authState,
        isSigningOut: authActionState.isLoading,
      ),
      onSignOut: () async {
        await ref.read(authControllerProvider.notifier).signOut();

        // Only leave the profile screen if sign-out succeeded.
        if (context.mounted && !ref.read(authControllerProvider).hasError) {
          Navigator.of(context).pop();
        }
      },
    );
  }
}
