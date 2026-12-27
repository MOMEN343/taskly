import 'package:flutter/material.dart';

import '../../../../core/managers/app_dimensions.dart';
import '../../../../core/managers/app_text_styles.dart';
import '../../../../core/theme/app_colors.dart';
import '../managers/task_strings.dart';
import '../providers/tasks_providers.dart';

/// Pure presentation card showing daily task completion progress.
class TaskSummaryCard extends StatelessWidget {
  const TaskSummaryCard({
    super.key,
    required this.isLoading,
    required this.hasError,
    required this.summary,
  });

  final bool isLoading;
  final bool hasError;
  final TaskSummary? summary;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (hasError || summary == null) {
      return const Text(TaskStrings.loadSummaryError);
    }

    final data = summary!;

    return Container(
      width: double.infinity,
      padding: AppDimensions.cardPaddingLarge,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radius22),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: AppColors.alphaLight),
            blurRadius: AppDimensions.shadowBlurXLarge,
            offset: AppDimensions.shadowOffsetXLarge,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: AppDimensions.progressLabelPadding,
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withValues(
                      alpha: AppColors.alphaBadge,
                    ),
                    borderRadius: BorderRadius.circular(AppDimensions.radius10),
                  ),
                  child: const Text(
                    TaskStrings.dailyProgressBadge,
                    style: AppTextStyles.uppercaseBadge,
                  ),
                ),
                const SizedBox(height: AppDimensions.space10),
                const Text(
                  TaskStrings.keepItUp,
                  style: AppTextStyles.sectionTitle,
                ),
                const SizedBox(height: AppDimensions.space4),
                Text(
                  TaskStrings.completedSummary(data.completed, data.total),
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: AppDimensions.space12),
                Row(
                  children: [
                    _StatusIndicator(
                      color: AppColors.success,
                      label: TaskStrings.doneLabel(data.completed),
                    ),
                    const SizedBox(width: AppDimensions.space14),
                    _StatusIndicator(
                      color: AppColors.warning,
                      label: TaskStrings.pendingLabel(data.pending),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: AppDimensions.space16),
          SizedBox(
            width: AppDimensions.progressRingSize,
            height: AppDimensions.progressRingSize,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: data.progress,
                  strokeWidth: AppDimensions.strokeWidthProgress,
                  strokeCap: StrokeCap.round,
                  backgroundColor: AppColors.border,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.secondary,
                  ),
                ),
                Center(
                  child: Text(
                    '${data.percentage}%',
                    style: AppTextStyles.progressPercent,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusIndicator extends StatelessWidget {
  final Color color;
  final String label;

  const _StatusIndicator({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: AppDimensions.dotSize8,
          height: AppDimensions.dotSize8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: AppDimensions.space6),
        Text(label, style: AppTextStyles.smallSemiBold),
      ],
    );
  }
}
