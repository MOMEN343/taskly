import 'package:flutter/material.dart';

import '../../../../core/managers/app_dimensions.dart';
import '../../../../core/managers/app_durations.dart';
import '../../../../core/managers/app_text_styles.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_util.dart';
import '../../data/models/task_model.dart';
import '../managers/task_priority_style.dart';

/// Pure presentation card for a single task item.
class TaskCard extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const TaskCard({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final priorityColor = task.priority.color;

    return Container(
      margin: AppDimensions.taskCardMargin,
      padding: AppDimensions.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radius18),
        border: Border.all(
          color: task.isCompleted
              ? AppColors.border.withValues(alpha: AppColors.alphaMuted)
              : AppColors.border,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: AppColors.alphaSubtle),
            blurRadius: AppDimensions.shadowBlurLarge,
            offset: AppDimensions.shadowOffsetLarge,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: onToggle,
            child: AnimatedContainer(
              duration: AppDurations.checkboxTransition,
              width: AppDimensions.checkboxSize,
              height: AppDimensions.checkboxSize,
              margin: AppDimensions.checkboxMargin,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: task.isCompleted
                    ? AppColors.secondary
                    : AppColors.transparent,
                border: Border.all(
                  color: task.isCompleted
                      ? AppColors.secondary
                      : AppColors.border,
                  width: AppDimensions.borderWidthThick,
                ),
              ),
              child: task.isCompleted
                  ? const Icon(
                      Icons.check,
                      size: AppDimensions.iconSize16,
                      color: AppColors.white,
                    )
                  : null,
            ),
          ),
          const SizedBox(width: AppDimensions.space14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        task.title,
                        style: AppTextStyles.taskTitle.copyWith(
                          color: task.isCompleted
                              ? AppColors.textSecondary.withValues(
                                  alpha: AppColors.alphaDim,
                                )
                              : AppColors.textPrimary,
                          decoration: task.isCompleted
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppDimensions.space8),
                    InkWell(
                      onTap: onEdit,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radius8,
                      ),
                      child: Container(
                        padding: AppDimensions.iconButtonPadding,
                        decoration: BoxDecoration(
                          color: AppColors.secondary.withValues(
                            alpha: AppColors.alphaTint,
                          ),
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radius8,
                          ),
                        ),
                        child: const Icon(
                          Icons.edit_outlined,
                          size: AppDimensions.iconSize16,
                          color: AppColors.secondary,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppDimensions.space6),
                    InkWell(
                      onTap: onDelete,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radius8,
                      ),
                      child: Container(
                        padding: AppDimensions.iconButtonPadding,
                        decoration: BoxDecoration(
                          color: AppColors.error.withValues(
                            alpha: AppColors.alphaTint,
                          ),
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radius8,
                          ),
                        ),
                        child: const Icon(
                          Icons.delete_outline_rounded,
                          size: AppDimensions.iconSize16,
                          color: AppColors.error,
                        ),
                      ),
                    ),
                  ],
                ),
                if (task.description != null &&
                    task.description!.isNotEmpty) ...[
                  const SizedBox(height: AppDimensions.space4),
                  Text(
                    task.description!,
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.textSecondary.withValues(
                        alpha: task.isCompleted
                            ? AppColors.alphaMuted
                            : AppColors.alphaStrong,
                      ),
                      decoration: task.isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                ],
                const SizedBox(height: AppDimensions.space12),
                Wrap(
                  spacing: AppDimensions.space8,
                  runSpacing: AppDimensions.space6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      padding: AppDimensions.tagPadding,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(
                          alpha: AppColors.alphaSoft,
                        ),
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radius6,
                        ),
                      ),
                      child: Text(
                        task.category,
                        style: AppTextStyles.tagPrimary,
                      ),
                    ),
                    Container(
                      padding: AppDimensions.tagPadding,
                      decoration: BoxDecoration(
                        color: priorityColor.withValues(
                          alpha: AppColors.alphaMedium,
                        ),
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radius6,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: AppDimensions.dotSize6,
                            height: AppDimensions.dotSize6,
                            decoration: BoxDecoration(
                              color: priorityColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: AppDimensions.space4),
                          Text(
                            task.priority.label,
                            style: AppTextStyles.tagBold.copyWith(
                              color: priorityColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.access_time_rounded,
                          size: AppDimensions.iconSizeSmall,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: AppDimensions.space3),
                        Text(
                          DateUtil.formatCurrentTime(task.createdAt),
                          style: AppTextStyles.small,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
