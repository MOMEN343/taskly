import 'package:flutter/material.dart';

import '../../../../core/managers/app_dimensions.dart';
import '../../../../core/managers/app_text_styles.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_util.dart';

/// Pure presentation horizontal strip of days.
class DateStrip extends StatelessWidget {
  const DateStrip({super.key, required this.days});

  final List<WeekDayItem> days;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: days.map((day) {
        if (day.isToday) {
          return Container(
            width: AppDimensions.dateItemWidth,
            padding: AppDimensions.dateItemPadding,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(AppDimensions.radius18),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(
                    alpha: AppColors.alphaShadow,
                  ),
                  blurRadius: AppDimensions.shadowBlurLarge,
                  offset: AppDimensions.shadowOffsetLarge,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  day.dayName,
                  style: AppTextStyles.dateName.copyWith(
                    color: AppColors.white.withValues(
                      alpha: AppColors.alphaHigh,
                    ),
                  ),
                ),
                const SizedBox(height: AppDimensions.space6),
                Text(day.dayNumber, style: AppTextStyles.dateNumberToday),
                const SizedBox(height: AppDimensions.space4),
                Container(
                  width: AppDimensions.dotSizeSmall,
                  height: AppDimensions.dotSizeSmall,
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          );
        }

        return Container(
          width: AppDimensions.dateItemWidth,
          padding: AppDimensions.dateItemPadding,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppDimensions.radius18),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(day.dayName, style: AppTextStyles.dateName),
              const SizedBox(height: AppDimensions.space6),
              Text(day.dayNumber, style: AppTextStyles.dateNumber),
              const SizedBox(height: AppDimensions.space9),
            ],
          ),
        );
      }).toList(),
    );
  }
}
