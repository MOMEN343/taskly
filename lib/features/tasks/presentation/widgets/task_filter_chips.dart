import 'package:flutter/material.dart';

import '../../../../core/managers/app_dimensions.dart';
import '../../../../core/managers/app_durations.dart';
import '../../../../core/managers/app_text_styles.dart';
import '../../../../core/theme/app_colors.dart';
import '../managers/task_strings.dart';
import '../providers/tasks_providers.dart';

/// Pure presentation horizontal list of task filter chips.
class TaskFilterChips extends StatelessWidget {
  const TaskFilterChips({
    super.key,
    required this.isLoading,
    required this.hasError,
    required this.currentFilter,
    required this.counts,
    required this.onSelectFilter,
  });

  final bool isLoading;
  final bool hasError;
  final TaskFilter currentFilter;
  final Map<TaskFilter, int> counts;
  final ValueChanged<TaskFilter> onSelectFilter;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (hasError) {
      return const Text(TaskStrings.loadFiltersError);
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: TaskFilter.values.map((filter) {
          final isSelected = filter == currentFilter;
          final count = counts[filter] ?? 0;

          return Padding(
            padding: AppDimensions.chipMargin,
            child: InkWell(
              borderRadius: BorderRadius.circular(AppDimensions.radius20),
              onTap: () => onSelectFilter(filter),
              child: AnimatedContainer(
                duration: AppDurations.chipTransition,
                padding: AppDimensions.chipPadding,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.surface,
                  borderRadius: BorderRadius.circular(AppDimensions.radius20),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withValues(
                              alpha: AppColors.alphaOverlay,
                            ),
                            blurRadius: AppDimensions.shadowBlurMedium,
                            offset: AppDimensions.shadowOffsetMedium,
                          ),
                        ]
                      : null,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      filter.label,
                      style: isSelected
                          ? AppTextStyles.chipSelected
                          : AppTextStyles.chipUnselected,
                    ),
                    const SizedBox(width: AppDimensions.space6),
                    Container(
                      padding: AppDimensions.countBadgePadding,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.white.withValues(
                                alpha: AppColors.alphaOverlay,
                              )
                            : AppColors.background,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radius10,
                        ),
                      ),
                      child: Text(
                        '$count',
                        style: AppTextStyles.tagBold.copyWith(
                          color: isSelected
                              ? AppColors.white
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
