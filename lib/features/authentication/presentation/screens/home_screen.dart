import 'package:flutter/material.dart';

import '../../../../core/managers/app_dimensions.dart';
import '../../../../core/managers/app_text_styles.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../tasks/presentation/managers/task_strings.dart';
import '../../../tasks/presentation/widgets/date_strip.dart';
import '../../../tasks/presentation/widgets/home_header.dart';
import '../../../tasks/presentation/widgets/task_card.dart';
import '../../../tasks/presentation/widgets/task_filter_chips.dart';
import '../../../tasks/presentation/widgets/task_summary_card.dart';
import '../controllers/home_controller.dart';

/// Pure presentation screen for the main task dashboard.
/// Data classes and preparation live in [HomeController]; Riverpod wiring lives in `HomePage`.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.data,
    required this.actions,
  });

  final HomeViewData data;
  final HomeActions actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppDimensions.homePadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeHeader(
                greeting: data.greeting,
                displayName: data.displayName,
                initial: data.userInitial,
                onProfileTap: actions.onProfileTap,
                onLogoutTap: actions.onLogoutTap,
              ),
              const SizedBox(height: AppDimensions.space22),
              DateStrip(days: data.weekDays),
              const SizedBox(height: AppDimensions.space20),
              TaskSummaryCard(
                isLoading: data.isSummaryLoading,
                hasError: data.hasSummaryError,
                summary: data.summary,
              ),
              const SizedBox(height: AppDimensions.space24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    TaskStrings.tasksTitle,
                    style: AppTextStyles.sectionTitle,
                  ),
                  if (!data.isTasksLoading && data.tasksErrorMessage == null)
                    Text(
                      TaskStrings.tasksCount(data.tasks.length),
                      style: AppTextStyles.captionMedium,
                    ),
                ],
              ),
              const SizedBox(height: AppDimensions.space12),
              TaskFilterChips(
                isLoading: data.isFiltersLoading,
                hasError: data.hasFiltersError,
                currentFilter: data.currentFilter,
                counts: data.filterCounts,
                onSelectFilter: actions.onSelectFilter,
              ),
              const SizedBox(height: AppDimensions.space16),
              _buildTaskList(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: actions.onAddTask,
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        elevation: AppDimensions.elevationFab,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, size: AppDimensions.iconSize28),
      ),
    );
  }

  Widget _buildTaskList() {
    if (data.isTasksLoading) {
      return const Center(
        child: Padding(
          padding: AppDimensions.pagePadding,
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (data.tasksErrorMessage != null) {
      return Center(
        child: Padding(
          padding: AppDimensions.pagePadding,
          child: Text(
            '${TaskStrings.loadTasksErrorPrefix}${data.tasksErrorMessage}',
          ),
        ),
      );
    }

    if (data.tasks.isEmpty) {
      return const Center(
        child: Padding(
          padding: AppDimensions.emptyStatePadding,
          child: Text(
            TaskStrings.emptyTasksMessage,
            style: AppTextStyles.secondaryText,
          ),
        ),
      );
    }

    return Column(
      children: data.tasks
          .map(
            (task) => TaskCard(
              task: task,
              onToggle: () => actions.onToggleTask(task),
              onDelete: () => actions.onDeleteTask(task.id),
              onEdit: () => actions.onEditTask(task),
            ),
          )
          .toList(),
    );
  }
}
