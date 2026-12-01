import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/tasks_controller.dart';
import '../model/task_model.dart';
import 'tasks_repository_provider.dart';

//هذا الملف أصبح مسؤولًا عن توفير مصادر البيانات والحالات المشتقة منها.
//عندنا فيه عدة Providers، وكل واحد له وظيفة مختلفة.

/*
HomeScreen
الشاشة تطلب بيانات المهام من filteredTasksProvider.

filteredTasksProvider
يراقب tasksStreamProvider.

tasksStreamProvider
يطلب watchTasks() من Repository.

TasksRepository
يحدد مسار المستخدم ويستمع إلى snapshots().

Firestore
يرسل Documents الخاصة بالمستخدم.

TaskModel.fromMap()
يحول كل Document إلى كائن Dart.

Riverpod ثم HomeScreen
تصل القائمة، وتُطبق الفلاتر، ويُحسب الملخص، ثم تتحدث الواجهة.ئ

*/

final tasksStreamProvider = StreamProvider<List<TaskModel>>((ref) {
  final repository = ref.watch(tasksRepositoryProvider);
  return repository.watchTasks();
});

//يطلب الستريم من ريبوزتري ثم يتولى ريفيربود الاشتراك فيه وإدارة حالاته

final tasksControllerProvider = AsyncNotifierProvider<TasksController, void>(
  TasksController.new,
);

enum TaskFilter {
  all(label: 'All'),
  pending(label: 'In Progress'),
  completed(label: 'Completed');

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

class TaskSummary {
  final int total;
  final int completed;
  final int pending;
  final double progress;

  const TaskSummary({
    required this.total,
    required this.completed,
    required this.pending,
    required this.progress,
  });
}

final taskSummaryProvider = Provider<AsyncValue<TaskSummary>>((ref) {
  final tasksAsync = ref.watch(tasksStreamProvider);

  return tasksAsync.whenData((tasks) {
    final total = tasks.length;
    final completed = tasks.where((t) => t.isCompleted).length;
    final pending = total - completed;
    final progress = total > 0 ? (completed / total) : 0.0;

    return TaskSummary(
      total: total,
      completed: completed,
      pending: pending,
      progress: progress,
    );
  });

  /*
مسؤوليته حساب الإحصائيات:
- إجمالي المهام.
- عدد المهام المكتملة.
- عدد المهام المعلقة.
- نسبة الإنجاز.

ويقرأ من tasksStreamProvider أيضًا.
يعني لما تتغير قائمة المهام، الملخص يُعاد حسابه تلقائيًا.
  */
});
