import 'package:flutter/material.dart';

import '../../../../core/managers/app_constants.dart';
import '../managers/auth_strings.dart';

/// Groups form keys, text controllers, and pure validation rules for `LoginScreen`.
class LoginFormController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  String get email => emailController.text.trim();
  String get password => passwordController.text;

  bool validate() => formKey.currentState?.validate() ?? false;

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AuthStrings.emptyEmailLogin;
    }
    if (!value.contains(AppConstants.emailAtSymbol)) {
      return AuthStrings.invalidEmailLogin;
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AuthStrings.emptyPasswordLogin;
    }
    return null;
  }

  void dispose() {
    emailController.dispose();
    passwordController.dispose();
  }
}

/// All display data needed by `LoginScreen`.
class LoginViewData {
  const LoginViewData({
    required this.form,
    required this.isPasswordVisible,
    required this.isLoading,
  });

  final LoginFormController form;
  final bool isPasswordVisible;
  final bool isLoading;
}

/// All user callbacks wired by `LoginPage` into `LoginScreen`.
class LoginActions {
  const LoginActions({
    required this.onTogglePasswordVisibility,
    required this.onLogin,
    required this.onForgotPassword,
    required this.onSignUp,
  });

  final VoidCallback onTogglePasswordVisibility;
  final VoidCallback onLogin;
  final VoidCallback onForgotPassword;
  final VoidCallback onSignUp;
}

/// Groups form keys, text controllers, and pure validation rules for `RegisterScreen`.
class RegisterFormController {
  static final _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  String get name => nameController.text.trim();
  String get email => emailController.text.trim();
  String get password => passwordController.text;

  bool validate() => formKey.currentState?.validate() ?? false;

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AuthStrings.emptyNameError;
    }
    if (value.trim().length < AppConstants.minNameLength) {
      return AuthStrings.shortNameError;
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AuthStrings.emptyEmail;
    }
    if (!_emailRegex.hasMatch(value.trim())) {
      return AuthStrings.invalidEmail;
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AuthStrings.emptyPassword;
    }
    if (value.length < AppConstants.minPasswordLength) {
      return AuthStrings.shortPasswordError;
    }
    return null;
  }

  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }
}

/// All display data needed by `RegisterScreen`.
class RegisterViewData {
  const RegisterViewData({
    required this.form,
    required this.isPasswordVisible,
    required this.isLoading,
  });

  final RegisterFormController form;
  final bool isPasswordVisible;
  final bool isLoading;
}

/// All user callbacks wired by `RegisterPage` into `RegisterScreen`.
class RegisterActions {
  const RegisterActions({
    required this.onTogglePasswordVisibility,
    required this.onRegister,
    required this.onBackToLogin,
  });

  final VoidCallback onTogglePasswordVisibility;
  final VoidCallback onRegister;
  final VoidCallback onBackToLogin;
}

/// Holds the email controller for `ForgotPasswordScreen`.
class ForgotPasswordFormController {
  final emailController = TextEditingController();

  String get email => emailController.text.trim();

  void dispose() {
    emailController.dispose();
  }
}

/// All display data needed by `ForgotPasswordScreen`.
class ForgotPasswordViewData {
  const ForgotPasswordViewData({
    required this.form,
    required this.isLoading,
  });

  final ForgotPasswordFormController form;
  final bool isLoading;
}
