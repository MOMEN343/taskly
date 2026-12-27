import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../../../core/utils/date_util.dart';
import '../../../../core/utils/greeting_util.dart';
import '../../../tasks/data/models/task_model.dart';
import '../../../tasks/presentation/providers/tasks_providers.dart';
import '../managers/auth_strings.dart';

/// All display data needed by `HomeScreen`.
class HomeViewData {
  const HomeViewData({
    required this.greeting,
    required this.displayName,
    required this.userInitial,
    required this.weekDays,
    required this.isSummaryLoading,
    required this.hasSummaryError,
    required this.summary,
    required this.isFiltersLoading,
    required this.hasFiltersError,
    required this.currentFilter,
    required this.filterCounts,
    required this.isTasksLoading,
    required this.tasksErrorMessage,
    required this.tasks,
  });

  final String greeting;
  final String displayName;
  final String userInitial;
  final List<WeekDayItem> weekDays;

  final bool isSummaryLoading;
  final bool hasSummaryError;
  final TaskSummary? summary;

  final bool isFiltersLoading;
  final bool hasFiltersError;
  final TaskFilter currentFilter;
  final Map<TaskFilter, int> filterCounts;

  final bool isTasksLoading;
  final String? tasksErrorMessage;
  final List<TaskModel> tasks;
}

/// All user callbacks wired by `HomePage` into `HomeScreen`.
class HomeActions {
  const HomeActions({
    required this.onProfileTap,
    required this.onLogoutTap,
    required this.onSelectFilter,
    required this.onToggleTask,
    required this.onDeleteTask,
    required this.onEditTask,
    required this.onAddTask,
  });

  final VoidCallback onProfileTap;
  final VoidCallback onLogoutTap;
  final ValueChanged<TaskFilter> onSelectFilter;
  final ValueChanged<TaskModel> onToggleTask;
  final ValueChanged<String> onDeleteTask;
  final ValueChanged<TaskModel> onEditTask;
  final VoidCallback onAddTask;
}

/// Prepares presentation data for `HomeScreen` so the screen only builds UI.
class HomeController {
  const HomeController();

  String _resolveDisplayName(User? user) {
    final displayName = user?.displayName;
    if (displayName != null && displayName.trim().isNotEmpty) {
      return displayName.trim();
    }
    final email = user?.email;
    if (email != null && email.isNotEmpty) {
      return email.split('@').first;
    }
    return AuthStrings.fallbackUserName;
  }

  HomeViewData buildViewData({
    required User? user,
    required AsyncValue<List<TaskModel>> tasksAsync,
    required AsyncValue<TaskSummary> summaryAsync,
    required AsyncValue<Map<TaskFilter, int>> filterCountsAsync,
    required TaskFilter currentFilter,
  }) {
    final displayName = _resolveDisplayName(user);
    final userInitial = displayName.isNotEmpty
        ? displayName[0].toUpperCase()
        : AuthStrings.fallbackInitial;

    return HomeViewData(
      greeting: GreetingUtil.greeting,
      displayName: displayName,
      userInitial: userInitial,
      weekDays: DateUtil.getCurrentWeekDays(),
      isSummaryLoading: summaryAsync.isLoading,
      hasSummaryError: summaryAsync.hasError,
      summary: summaryAsync.value,
      isFiltersLoading: filterCountsAsync.isLoading,
      hasFiltersError: filterCountsAsync.hasError,
      currentFilter: currentFilter,
      filterCounts: filterCountsAsync.value ?? const {},
      isTasksLoading: tasksAsync.isLoading,
      tasksErrorMessage: tasksAsync.hasError
          ? ErrorMapper.message(tasksAsync.error)
          : null,
      tasks: tasksAsync.value ?? const [],
    );
  }
}
