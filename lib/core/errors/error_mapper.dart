import 'dart:async';

import 'package:firebase_auth_training/core/managers/error_strings.dart';
import 'package:firebase_auth_training/features/authentication/data/exceptions/auth_exception.dart';
import 'package:firebase_core/firebase_core.dart';

abstract final class ErrorMapper {
  static String message(Object? error) {
    if (error is AuthException) return error.message;
    if (error is TimeoutException) return ErrorStrings.timeout;
    if (error is StateError) return ErrorStrings.signInRequired;
    if (error is FirebaseException) {
      return switch (error.code) {
        'permission-denied' => ErrorStrings.permissionDenied,
        'unavailable' => ErrorStrings.unavailable,
        'not-found' => ErrorStrings.notFound,
        'deadline-exceeded' => ErrorStrings.timeout,
        _ => auth(error.code, fallback: ErrorStrings.unexpected),
      };
    }
    return ErrorStrings.unexpected;
  }

  static String auth(
    String code, {
    String fallback = ErrorStrings.authDefault,
  }) {
    return switch (code) {
      'invalid-email' => ErrorStrings.invalidEmail,
      'user-disabled' => ErrorStrings.userDisabled,
      'user-not-found' => ErrorStrings.userNotFound,
      'wrong-password' => ErrorStrings.wrongPassword,
      'invalid-credential' => ErrorStrings.invalidCredential,
      'email-already-in-use' => ErrorStrings.emailAlreadyInUse,
      'weak-password' => ErrorStrings.weakPassword,
      'operation-not-allowed' => ErrorStrings.operationNotAllowed,
      'too-many-requests' => ErrorStrings.tooManyRequests,
      'network-request-failed' => ErrorStrings.networkRequestFailed,
      _ => fallback,
    };
  }
}
