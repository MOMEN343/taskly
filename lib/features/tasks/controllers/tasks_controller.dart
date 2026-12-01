import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/task_model.dart';
import '../providers/tasks_repository_provider.dart';

class TasksController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> addTask(TaskModel task) async {
    state = const AsyncLoading(); //تعني أن عملية الإضافة بدأت

    state = await AsyncValue.guard(() async {
      await ref.read(tasksRepositoryProvider).addTask(task);
    });
  }
  /*
    AsyncValue.guard
يحوّل نجاح العملية إلى حالة نجاح  
أو يلتقط الخطأ ويضعه في حالة الخطأ.
    */

  Future<void> toggleTaskCompletion({
    required String taskId,
    required bool isCompleted,
  }) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      await ref
          .read(tasksRepositoryProvider)
          .updateTaskCompletion(taskId: taskId, isCompleted: isCompleted);
    });
  }

    Future<void> deleteTask(String taskId) async {
    state = const AsyncLoading(); //تعني أن عملية الإضافة بدأت

    state = await AsyncValue.guard(() async {
      await ref.read(tasksRepositoryProvider).deleteTask(taskId);
    });
  }

  Future<void> editTask(TaskModel task) async {
    state = const AsyncLoading(); 

    state = await AsyncValue.guard(() async {
      await ref.read(tasksRepositoryProvider).updateTask(task);
    });
  }
}
