import 'package:flutter/material.dart';

import '../../../../core/managers/app_dimensions.dart';
import '../../../../core/managers/app_text_styles.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/profile_controller.dart';
import '../managers/auth_strings.dart';

/// Pure presentation screen for displaying the signed-in user's profile.
/// Data preparation lives in [ProfileController]; Riverpod wiring lives in `ProfilePage`.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.data,
    required this.onSignOut,
  });

  final ProfileViewData data;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          AuthStrings.profileTitle,
          style: AppTextStyles.appBarTitle,
        ),
        backgroundColor: AppColors.background,
        elevation: AppDimensions.elevationNone,
        centerTitle: false,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (data.isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }

    if (data.errorMessage != null) {
      return Center(
        child: Padding(
          padding: AppDimensions.pagePadding,
          child: Text(
            '${AuthStrings.profileLoadErrorPrefix}${data.errorMessage}',
            style: AppTextStyles.errorText,
          ),
        ),
      );
    }

    final profile = data.profile;
    if (profile == null) {
      return const Center(
        child: Text(
          AuthStrings.noAuthenticatedUser,
          style: AppTextStyles.secondaryText,
        ),
      );
    }

    return SingleChildScrollView(
      padding: AppDimensions.profilePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: AppDimensions.profileHeaderPadding,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(AppDimensions.radius24),
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: AppDimensions.profileAvatarRadius,
                  backgroundColor: AppColors.surface,
                  child: Icon(
                    Icons.person_rounded,
                    size: AppDimensions.iconSize52,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: AppDimensions.space18),
                Text(profile.headerName, style: AppTextStyles.profileName),
                const SizedBox(height: AppDimensions.space8),
                Text(profile.email, style: AppTextStyles.profileEmail),
                const SizedBox(height: AppDimensions.space16),
                Container(
                  padding: AppDimensions.badgePadding,
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(
                      alpha: AppColors.alphaMedium,
                    ),
                    borderRadius: BorderRadius.circular(AppDimensions.radius20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.verified_user_outlined,
                        color: AppColors.white,
                        size: AppDimensions.iconSize16,
                      ),
                      SizedBox(width: AppDimensions.space6),
                      Text(
                        AuthStrings.memberBadge,
                        style: AppTextStyles.memberBadge,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.space28),
          const Text(
            AuthStrings.accountInformation,
            style: AppTextStyles.sectionTitle,
          ),
          const SizedBox(height: AppDimensions.space14),
          Container(
            padding: AppDimensions.infoCardPadding,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppDimensions.radius20),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                _ProfileInfoRow(
                  icon: Icons.person_outline_rounded,
                  title: AuthStrings.displayName,
                  value: profile.displayName,
                ),
                const Padding(
                  padding: AppDimensions.dividerVerticalPadding,
                  child: Divider(
                    height: AppDimensions.dividerHeight,
                    color: AppColors.border,
                  ),
                ),
                _ProfileInfoRow(
                  icon: Icons.email_outlined,
                  title: AuthStrings.emailLabel,
                  value: profile.emailValue,
                ),
                const Padding(
                  padding: AppDimensions.dividerVerticalPadding,
                  child: Divider(
                    height: AppDimensions.dividerHeight,
                    color: AppColors.border,
                  ),
                ),
                _ProfileInfoRow(
                  icon: Icons.verified_outlined,
                  title: AuthStrings.emailVerification,
                  value: profile.isEmailVerified
                      ? AuthStrings.verified
                      : AuthStrings.notVerified,
                  valueColor: profile.isEmailVerified
                      ? AppColors.success
                      : AppColors.textSecondary,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.space28),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: data.isSigningOut ? null : onSignOut,
              icon: data.isSigningOut
                  ? const SizedBox(
                      width: AppDimensions.loaderSizeSmall,
                      height: AppDimensions.loaderSizeSmall,
                      child: CircularProgressIndicator(
                        strokeWidth: AppDimensions.strokeWidthThin,
                        color: AppColors.error,
                      ),
                    )
                  : const Icon(Icons.logout_rounded),
              label: Text(
                data.isSigningOut
                    ? AuthStrings.signingOut
                    : AuthStrings.logout,
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.error,
                side: const BorderSide(color: AppColors.error),
                padding: AppDimensions.logoutButtonPadding,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radius14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileInfoRow extends StatelessWidget {
  const _ProfileInfoRow({
    required this.icon,
    required this.title,
    required this.value,
    this.valueColor = AppColors.textPrimary,
  });

  final IconData icon;
  final String title;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: AppDimensions.infoIconBoxSize,
          height: AppDimensions.infoIconBoxSize,
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(AppDimensions.radius12),
          ),
          child: Icon(
            icon,
            color: AppColors.secondary,
            size: AppDimensions.iconSize21,
          ),
        ),
        const SizedBox(width: AppDimensions.space14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.small),
              const SizedBox(height: AppDimensions.space4),
              Text(
                value,
                style: AppTextStyles.infoValue.copyWith(color: valueColor),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
