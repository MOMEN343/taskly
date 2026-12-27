import 'package:flutter/material.dart';

import '../../../../core/managers/app_dimensions.dart';
import '../controllers/auth_form_controllers.dart';
import '../managers/auth_strings.dart';

/// Pure presentation screen for requesting a password reset email.
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({
    super.key,
    required this.data,
    required this.onSendResetLink,
  });

  final ForgotPasswordViewData data;
  final VoidCallback onSendResetLink;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AuthStrings.forgotPasswordTitle)),
      body: Padding(
        padding: AppDimensions.pagePadding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              AuthStrings.forgotPasswordSubtitle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.space24),
            TextField(
              controller: data.form.emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: AuthStrings.emailShortLabel,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: AppDimensions.space20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: data.isLoading ? null : onSendResetLink,
                child: data.isLoading
                    ? const CircularProgressIndicator()
                    : const Text(AuthStrings.sendResetLink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
