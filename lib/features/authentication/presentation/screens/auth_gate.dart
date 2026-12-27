import 'package:flutter/material.dart';

import '../managers/auth_strings.dart';

/// Pure presentation widget that renders loading, error, or the active child.
class AuthGate extends StatelessWidget {
  const AuthGate({
    super.key,
    required this.isLoading,
    required this.errorMessage,
    required this.child,
  });

  final bool isLoading;
  final String? errorMessage;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (errorMessage != null) {
      return Scaffold(
        body: Center(
          child: Text('${AuthStrings.genericErrorPrefix}$errorMessage'),
        ),
      );
    }

    return child;
  }
}
