import 'package:flutter/material.dart';

import '../../../../core/managers/app_dimensions.dart';
import '../../../../core/managers/app_text_styles.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/auth_form_controllers.dart';
import '../managers/auth_strings.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_text_field.dart';

/// Pure presentation screen for user sign-in.
/// Data classes live in `auth_form_controllers.dart`; state & navigation live in `LoginPage`.
class LoginScreen extends StatelessWidget {
  const LoginScreen({
    super.key,
    required this.data,
    required this.actions,
  });

  final LoginViewData data;
  final LoginActions actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: AppDimensions.pagePadding,
            child: Form(
              key: data.form.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const AuthHeader(
                    title: AuthStrings.loginTitle,
                    subtitle: AuthStrings.loginSubtitle,
                  ),
                  const SizedBox(height: AppDimensions.space40),
                  AuthTextField(
                    controller: data.form.emailController,
                    label: AuthStrings.emailLabel,
                    hint: AuthStrings.emailHint,
                    prefixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: data.form.validateEmail,
                  ),
                  const SizedBox(height: AppDimensions.space20),
                  AuthTextField(
                    controller: data.form.passwordController,
                    label: AuthStrings.passwordLabel,
                    hint: AuthStrings.passwordHint,
                    prefixIcon: Icons.lock_outline,
                    obscureText: !data.isPasswordVisible,
                    suffixIcon: IconButton(
                      onPressed: actions.onTogglePasswordVisibility,
                      icon: Icon(
                        data.isPasswordVisible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                    ),
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) {
                      if (!data.isLoading) actions.onLogin();
                    },
                    validator: data.form.validatePassword,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      onPressed: actions.onForgotPassword,
                      child: const Text(AuthStrings.forgotPassword),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space30),
                  ElevatedButton(
                    onPressed: data.isLoading ? null : actions.onLogin,
                    child: data.isLoading
                        ? const SizedBox(
                            width: AppDimensions.loaderSize,
                            height: AppDimensions.loaderSize,
                            child: CircularProgressIndicator(
                              strokeWidth: AppDimensions.strokeWidthThin,
                              color: AppColors.white,
                            ),
                          )
                        : const Text(AuthStrings.loginButton),
                  ),
                  const SizedBox(height: AppDimensions.space20),
                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      const Text(
                        AuthStrings.noAccount,
                        style: AppTextStyles.secondaryText,
                      ),
                      TextButton(
                        onPressed: actions.onSignUp,
                        child: const Text(AuthStrings.signUp),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
