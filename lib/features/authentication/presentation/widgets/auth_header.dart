import 'package:flutter/material.dart';

import '../../../../core/managers/app_dimensions.dart';
import '../../../../core/managers/app_text_styles.dart';
import '../../../../core/theme/app_colors.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthHeader({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: AppDimensions.logoContainerSize,
          height: AppDimensions.logoContainerSize,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(AppDimensions.radius24),
          ),
          child: const Icon(
            Icons.checklist_rounded,
            color: AppColors.white,
            size: AppDimensions.iconSize42,
          ),
        ),
        const SizedBox(height: AppDimensions.space24),
        Text(
          title,
          textAlign: TextAlign.center,
          style: AppTextStyles.authTitle,
        ),
        const SizedBox(height: AppDimensions.space10),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.authSubtitle,
        ),
      ],
    );
  }
}
