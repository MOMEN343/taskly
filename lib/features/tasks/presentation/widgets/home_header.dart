import 'package:flutter/material.dart';

import '../../../../core/managers/app_dimensions.dart';
import '../../../../core/managers/app_text_styles.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../authentication/presentation/managers/auth_strings.dart';

/// Pure presentation header shown at the top of the home screen.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.greeting,
    required this.displayName,
    required this.initial,
    required this.onProfileTap,
    required this.onLogoutTap,
  });

  final String greeting;
  final String displayName;
  final String initial;
  final VoidCallback onProfileTap;
  final VoidCallback onLogoutTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: onProfileTap,
          child: Container(
            padding: AppDimensions.avatarRingPadding,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.secondary.withValues(
                  alpha: AppColors.alphaBorder,
                ),
                width: AppDimensions.borderWidthThick,
              ),
            ),
            child: CircleAvatar(
              radius: AppDimensions.avatarRadius,
              backgroundColor: AppColors.secondary.withValues(
                alpha: AppColors.alphaMedium,
              ),
              child: Text(initial, style: AppTextStyles.avatarInitial),
            ),
          ),
        ),
        const SizedBox(width: AppDimensions.space14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(greeting, style: AppTextStyles.captionMedium),
                  const SizedBox(width: AppDimensions.space4),
                  const Icon(
                    Icons.waving_hand_rounded,
                    size: AppDimensions.iconSize14,
                    color: AppColors.warning,
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.space2),
              Text(
                displayName,
                style: AppTextStyles.userName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: AuthStrings.profileTooltip,
          onPressed: onProfileTap,
          icon: Container(
            width: AppDimensions.iconBoxSize,
            height: AppDimensions.iconBoxSize,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppDimensions.radius12),
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(
              Icons.person_outline_rounded,
              size: AppDimensions.iconSize20,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        IconButton(
          tooltip: AuthStrings.logoutTooltip,
          onPressed: onLogoutTap,
          icon: Container(
            width: AppDimensions.iconBoxSize,
            height: AppDimensions.iconBoxSize,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppDimensions.radius12),
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(
              Icons.logout_rounded,
              size: AppDimensions.iconSize18,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}
