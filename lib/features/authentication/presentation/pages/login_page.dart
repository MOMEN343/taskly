import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/auth_controller.dart';
import '../controllers/auth_form_controllers.dart';
import '../providers/auth_providers.dart';
import '../screens/login_screen.dart';
import 'forgot_password_page.dart';
import 'register_page.dart';

/// Connects `AuthController`, [LoginFormController], SnackBars, and navigation to [LoginScreen].
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _form = LoginFormController();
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

  void _login() {
    if (!_form.validate()) return;

    FocusScope.of(context).unfocus();
    ref
        .read(authControllerProvider.notifier)
        .signIn(email: _form.email, password: _form.password);
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    // Show errors only when this page is the active top route.
    ref.listen(authControllerProvider, (previous, next) {
      if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;

      if (next.hasError && !next.isLoading) {
        _showError(ErrorMapper.message(next.error));
      }
    });

    ref.listen(authStateProvider, (previous, next) {
      if (next.value != null) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..clearSnackBars();
      }
    });

    return LoginScreen(
      data: LoginViewData(
        form: _form,
        isPasswordVisible: _isPasswordVisible,
        isLoading: authState.isLoading,
      ),
      actions: LoginActions(
        onTogglePasswordVisibility: () {
          setState(() => _isPasswordVisible = !_isPasswordVisible);
        },
        onLogin: _login,
        onForgotPassword: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const ForgotPasswordPage()),
          );
        },
        onSignUp: () {
          ScaffoldMessenger.of(context).clearSnackBars();
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const RegisterPage()),
          );
        },
      ),
    );
  }
}
