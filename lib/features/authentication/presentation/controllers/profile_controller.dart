import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/error_mapper.dart';
import '../managers/auth_strings.dart';

/// User profile fields rendered inside `ProfileScreen`.
class ProfileUserData {
  const ProfileUserData({
    required this.headerName,
    required this.displayName,
    required this.email,
    required this.emailValue,
    required this.isEmailVerified,
  });

  final String headerName;
  final String displayName;
  final String email;
  final String emailValue;
  final bool isEmailVerified;
}

/// All display data needed by `ProfileScreen`.
class ProfileViewData {
  const ProfileViewData({
    required this.isLoading,
    required this.errorMessage,
    required this.profile,
    required this.isSigningOut,
  });

  final bool isLoading;
  final String? errorMessage;
  final ProfileUserData? profile;
  final bool isSigningOut;
}

/// Converts auth state into [ProfileViewData] outside the UI.
class ProfileController {
  const ProfileController();

  ProfileViewData buildViewData({
    required AsyncValue<User?> authState,
    required bool isSigningOut,
  }) {
    final user = authState.value;
    final profile = user == null ? null : _mapUser(user);

    return ProfileViewData(
      isLoading: authState.isLoading,
      errorMessage: authState.hasError
          ? ErrorMapper.message(authState.error)
          : null,
      profile: profile,
      isSigningOut: isSigningOut,
    );
  }

  ProfileUserData _mapUser(User user) {
    final hasName = user.displayName?.isNotEmpty == true;
    return ProfileUserData(
      headerName: hasName ? user.displayName! : AuthStrings.defaultUserName,
      displayName: hasName ? user.displayName! : AuthStrings.notSet,
      email: user.email ?? '',
      emailValue: user.email ?? AuthStrings.notAvailable,
      isEmailVerified: user.emailVerified,
    );
  }
}
