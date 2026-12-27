import 'package:flutter/material.dart';

import '../../../../core/managers/app_dimensions.dart';
import '../../../../core/managers/app_text_styles.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/auth_form_controllers.dart';
import '../managers/auth_strings.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_text_field.dart';

/// Pure presentation screen for account registration.
/// Data classes live in `auth_form_controllers.dart`; state & navigation live in `RegisterPage`.
class RegisterScreen extends StatelessWidget {
  const RegisterScreen({
    super.key,
    required this.data,
    required this.actions,
  });

  final RegisterViewData data;
  final RegisterActions actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: AppDimensions.registerPadding,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppDimensions.formMaxWidth,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: actions.onBackToLogin,
                      icon: const Icon(Icons.arrow_back_ios_new),
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space20),
                  const AuthHeader(
                    title: AuthStrings.registerTitle,
                    subtitle: AuthStrings.registerSubtitle,
                  ),
                  const SizedBox(height: AppDimensions.space36),
                  Form(
                    key: data.form.formKey,
                    child: Column(
                      children: [
                        AuthTextField(
                          controller: data.form.nameController,
                          label: AuthStrings.fullNameLabel,
                          hint: AuthStrings.fullNameHint,
                          prefixIcon: Icons.person_outline_rounded,
                          keyboardType: TextInputType.name,
                          textInputAction: TextInputAction.next,
                          validator: data.form.validateName,
                        ),
                        const SizedBox(height: AppDimensions.space20),
                        AuthTextField(
                          controller: data.form.emailController,
                          label: AuthStrings.emailLabel,
                          hint: AuthStrings.emailHint,
                          prefixIcon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                          validator: data.form.validateEmail,
                        ),
                        const SizedBox(height: AppDimensions.space24),
                        AuthTextField(
                          controller: data.form.passwordController,
                          label: AuthStrings.passwordLabel,
                          hint: AuthStrings.createPasswordHint,
                          prefixIcon: Icons.lock_outline_rounded,
                          obscureText: !data.isPasswordVisible,
                          textInputAction: TextInputAction.done,
                          onFieldSubmitted: (_) => actions.onRegister(),
                          suffixIcon: IconButton(
                            onPressed: actions.onTogglePasswordVisibility,
                            icon: Icon(
                              data.isPasswordVisible
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                            ),
                          ),
                          validator: data.form.validatePassword,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space12),
                  const Text(
                    AuthStrings.passwordRequirement,
                    style: AppTextStyles.small,
                  ),
                  const SizedBox(height: AppDimensions.space32),
                  SizedBox(
                    height: AppDimensions.buttonHeight,
                    child: ElevatedButton(
                      onPressed: data.isLoading ? null : actions.onRegister,
                      child: data.isLoading
                          ? const SizedBox(
                              width: AppDimensions.loaderSize,
                              height: AppDimensions.loaderSize,
                              child: CircularProgressIndicator(
                                strokeWidth: AppDimensions.strokeWidthMedium,
                                color: AppColors.white,
                              ),
                            )
                          : const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(AuthStrings.registerTitle),
                                SizedBox(width: AppDimensions.space10),
                                Icon(Icons.arrow_forward_rounded),
                              ],
                            ),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        AuthStrings.alreadyHaveAccount,
                        style: AppTextStyles.bodySecondary,
                      ),
                      TextButton(
                        onPressed: actions.onBackToLogin,
                        child: const Text(
                          AuthStrings.loginButton,
                          style: AppTextStyles.linkBold,
                        ),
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
