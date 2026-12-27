import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/auth_controller.dart';
import '../controllers/auth_form_controllers.dart';
import '../providers/auth_providers.dart';
import '../screens/register_screen.dart';

/// Connects `AuthController`, [RegisterFormController], SnackBars, and navigation to [RegisterScreen].
class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _form = RegisterFormController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _showError(String message) {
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

  void _register() {
    if (!_form.validate()) return;

    FocusScope.of(context).unfocus();
    ref
        .read(authControllerProvider.notifier)
        .signUp(
          name: _form.name,
          email: _form.email,
          password: _form.password,
        );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    ref.listen(authControllerProvider, (previous, next) {
      if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;

      if (next.hasError && !next.isLoading) {
        _showError(ErrorMapper.message(next.error));
      }
    });

    // Return to the root AuthGate once account creation signs the user in.
    ref.listen(authStateProvider, (previous, next) {
      if (next.value != null && mounted) {
        ScaffoldMessenger.of(context).clearSnackBars();
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    });

    return RegisterScreen(
      data: RegisterViewData(
        form: _form,
        isPasswordVisible: _isPasswordVisible,
        isLoading: authState.isLoading,
      ),
      actions: RegisterActions(
        onTogglePasswordVisibility: () {
          setState(() => _isPasswordVisible = !_isPasswordVisible);
        },
        onRegister: _register,
        onBackToLogin: () {
          ScaffoldMessenger.of(context).clearSnackBars();
          Navigator.of(context).pop();
        },
      ),
    );
  }
}
