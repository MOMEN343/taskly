import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../../../core/managers/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../tasks/data/models/task_model.dart';
import '../../../tasks/presentation/managers/task_strings.dart';
import '../../../tasks/presentation/providers/tasks_providers.dart';
import '../../../tasks/presentation/widgets/add_task_bottom_sheet.dart';
import '../controllers/auth_controller.dart';
import '../controllers/home_controller.dart';
import '../providers/auth_providers.dart';
import '../screens/home_screen.dart';
import 'profile_page.dart';

/// Connects auth and task providers to [HomeScreen] via [HomeController].
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  static const _controller = HomeController();

  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.error,
        ),
      );
  }

  void _openTaskSheet(
    BuildContext context,
    WidgetRef ref, {
    TaskModel? task,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radius24),
        ),
      ),
      builder: (sheetContext) => AddTaskBottomSheet(
        task: task,
        onSubmit: (submittedTask) async {
          final tasksController = ref.read(tasksControllerProvider.notifier);

          if (task == null) {
            await tasksController.addTask(submittedTask);
          } else {
            await tasksController.editTask(submittedTask);
          }

          if (!sheetContext.mounted) return;

          final result = ref.read(tasksControllerProvider);
          if (result.hasError) {
            ScaffoldMessenger.of(sheetContext).showSnackBar(
              SnackBar(
                content: Text(
                  '${TaskStrings.saveTaskErrorPrefix}${ErrorMapper.message(result.error)}',
                ),
                behavior: SnackBarBehavior.floating,
                backgroundColor: AppColors.error,
              ),
            );
            return;
          }

          Navigator.of(sheetContext).pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Surface sign-out errors (e.g. unsynced offline changes).
    ref.listen(authControllerProvider, (previous, next) {
      if (ModalRoute.of(context)?.isCurrent != true) return;
      if (next.hasError && !next.isLoading) {
        _showError(context, ErrorMapper.message(next.error));
      }
    });

    // Surface task action errors (toggle completion / delete).
    ref.listen(tasksControllerProvider, (previous, next) {
      if (ModalRoute.of(context)?.isCurrent != true) return;
      if (next.hasError && !next.isLoading) {
        _showError(context, ErrorMapper.message(next.error));
      }
    });

    final viewData = _controller.buildViewData(
      user: ref.watch(authStateProvider).value,
      tasksAsync: ref.watch(filteredTasksProvider),
      summaryAsync: ref.watch(taskSummaryProvider),
      filterCountsAsync: ref.watch(taskFilterCountsProvider),
      currentFilter: ref.watch(taskFilterProvider),
    );

    final actions = HomeActions(
      onProfileTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const ProfilePage()),
        );
      },
      onLogoutTap: () {
        ref.read(authControllerProvider.notifier).signOut();
      },
      onSelectFilter: (filter) {
        ref.read(taskFilterProvider.notifier).setFilter(filter);
      },
      onToggleTask: (task) {
        ref
            .read(tasksControllerProvider.notifier)
            .toggleTaskCompletion(
              taskId: task.id,
              isCompleted: !task.isCompleted,
            );
      },
      onDeleteTask: (taskId) {
        ref.read(tasksControllerProvider.notifier).deleteTask(taskId);
      },
      onEditTask: (task) => _openTaskSheet(context, ref, task: task),
      onAddTask: () => _openTaskSheet(context, ref),
    );

    return HomeScreen(data: viewData, actions: actions);
  }
}
