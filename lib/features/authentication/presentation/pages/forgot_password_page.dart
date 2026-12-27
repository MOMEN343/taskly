import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/auth_controller.dart';
import '../controllers/auth_form_controllers.dart';
import '../managers/auth_strings.dart';
import '../screens/forgot_password_screen.dart';

/// Connects `AuthController`, [ForgotPasswordFormController], and SnackBar feedback to [ForgotPasswordScreen].
class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final _form = ForgotPasswordFormController();

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    ref.listen(authControllerProvider, (previous, next) {
      if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;

      if (next.hasError && !next.isLoading) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(ErrorMapper.message(next.error)),
              behavior: SnackBarBehavior.floating,
              backgroundColor: AppColors.error,
            ),
          );
      }

      if (previous?.isLoading == true && !next.isLoading && !next.hasError) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            const SnackBar(
              content: Text(AuthStrings.resetEmailSent),
              behavior: SnackBarBehavior.floating,
              backgroundColor: AppColors.secondary,
            ),
          );
      }
    });

    return ForgotPasswordScreen(
      data: ForgotPasswordViewData(
        form: _form,
        isLoading: authState.isLoading,
      ),
      onSendResetLink: () {
        ref
            .read(authControllerProvider.notifier)
            .sendPasswordResetEmail(_form.email);
      },
    );
  }
}
