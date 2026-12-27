/// Fixed UI labels and messages for the tasks feature.
abstract final class TaskStrings {
  static const String tasksTitle = 'Tasks';
  static const String emptyTasksMessage = 'No tasks in this section!';
  static const String loadTasksErrorPrefix = 'Failed to load tasks: ';
  static const String loadFiltersError = 'Failed to load task filters';
  static const String loadSummaryError = 'Failed to load task summary';
  static const String saveTaskErrorPrefix = 'Failed to save task: ';

  // Summary card
  static const String dailyProgressBadge = 'DAILY PROGRESS';
  static const String keepItUp = 'Keep it up!';
  static String tasksCount(int count) => '$count tasks';
  static String completedSummary(int completed, int total) =>
      '$completed of $total tasks completed today';
  static String doneLabel(int count) => '$count Done';
  static String pendingLabel(int count) => '$count Pending';

  // Add / Edit bottom sheet
  static const String createTaskTitle = 'Create New Task';
  static const String editTaskTitle = 'Edit Task';
  static const String taskTitleLabel = 'Task Title';
  static const String taskTitleHint = 'What needs to be done?';
  static const String taskTitleError = 'Please enter a task title';
  static const String descriptionLabel = 'Description (Optional)';
  static const String descriptionHint = 'Add notes, links or sub-steps...';
  static const String categoryLabel = 'Category';
  static const String priorityLabel = 'Priority';
  static const String addTaskButton = 'Add Task';
  static const String saveChangesButton = 'Save Changes';

  // Filter labels
  static const String filterAll = 'All';
  static const String filterPending = 'In Progress';
  static const String filterCompleted = 'Completed';
}
