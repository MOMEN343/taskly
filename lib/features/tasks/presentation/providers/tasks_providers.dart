import 'package:firebase_auth_training/core/managers/app_constants.dart';
import 'package:firebase_auth_training/features/authentication/presentation/providers/auth_providers.dart';
import 'package:firebase_auth_training/features/tasks/data/models/task_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/tasks_controller.dart';
import '../managers/task_strings.dart';
import 'tasks_repository_provider.dart';

/// Streams the current user's tasks from Firestore via [TasksRepository].
/// Watches [currentUserIdProvider] so changing or clearing the user immediately
/// disposes the previous stream and never leaks tasks across accounts.
final tasksStreamProvider = StreamProvider<List<TaskModel>>((ref) {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) {
    return Stream.value(const []);
  }

  final repository = ref.watch(tasksRepositoryProvider);
  return repository.watchTasks();
});

final tasksControllerProvider = AsyncNotifierProvider<TasksController, void>(
  TasksController.new,
);

enum TaskFilter {
  all(label: TaskStrings.filterAll),
  pending(label: TaskStrings.filterPending),
  completed(label: TaskStrings.filterCompleted);

  final String label;
  const TaskFilter({required this.label});
}

class TaskFilterNotifier extends Notifier<TaskFilter> {
  @override
  TaskFilter build() => TaskFilter.all;

  void setFilter(TaskFilter filter) {
    state = filter;
  }
}

final taskFilterProvider = NotifierProvider<TaskFilterNotifier, TaskFilter>(
  TaskFilterNotifier.new,
);

/// Derives the visible task list whenever tasks or the selected filter change.
final filteredTasksProvider = Provider<AsyncValue<List<TaskModel>>>((ref) {
  final tasksAsync = ref.watch(tasksStreamProvider);
  final filter = ref.watch(taskFilterProvider);

  return tasksAsync.whenData((tasks) {
    return switch (filter) {
      TaskFilter.all => tasks,
      TaskFilter.pending => tasks.where((t) => !t.isCompleted).toList(),
      TaskFilter.completed => tasks.where((t) => t.isCompleted).toList(),
    };
  });
});

/// Precomputes badge counts per filter so filter chips stay presentation-only.
final taskFilterCountsProvider = Provider<AsyncValue<Map<TaskFilter, int>>>((
  ref,
) {
  final tasksAsync = ref.watch(tasksStreamProvider);

  return tasksAsync.whenData((tasks) {
    final completed = tasks.where((t) => t.isCompleted).length;
    return {
      TaskFilter.all: tasks.length,
      TaskFilter.pending: tasks.length - completed,
      TaskFilter.completed: completed,
    };
  });
});

class TaskSummary {
  final int total;
  final int completed;
  final int pending;
  final double progress;
  final int percentage;

  const TaskSummary({
    required this.total,
    required this.completed,
    required this.pending,
    required this.progress,
    required this.percentage,
  });
}

/// Calculates daily task statistics outside the UI layer.
final taskSummaryProvider = Provider<AsyncValue<TaskSummary>>((ref) {
  final tasksAsync = ref.watch(tasksStreamProvider);

  return tasksAsync.whenData((tasks) {
    final total = tasks.length;
    final completed = tasks.where((t) => t.isCompleted).length;
    final pending = total - completed;
    final progress = total > 0
        ? (completed / total)
        : AppConstants.emptyProgress;

    return TaskSummary(
      total: total,
      completed: completed,
      pending: pending,
      progress: progress,
      percentage: (progress * AppConstants.percentMultiplier).toInt(),
    );
  });
});
