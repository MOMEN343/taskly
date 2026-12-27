import 'package:firebase_auth_training/features/analytics/data/firebase_analytics_service.dart';
import 'package:firebase_auth_training/features/analytics/presentation/providers/analytics_providers.dart';
import 'package:firebase_auth_training/features/tasks/data/models/task_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/tasks_repository_provider.dart';

class TasksController extends AsyncNotifier<void> {
  FirebaseAnalyticsService get _analyticsService {
    return ref.read(firebaseAnalyticsServiceProvider);
  }

  @override
  Future<void> build() async {}

  Future<void> addTask(TaskModel task) async {
    state = const AsyncLoading();

    try {
      ref.read(tasksRepositoryProvider).addTask(task);
      try {
        await _analyticsService.logTaskCreated();
      } catch (_) {}
      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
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
      if (isCompleted) {
        try {
          await _analyticsService.logTaskCompleted();
        } catch (_) {}
      }
    });
  }

  Future<void> deleteTask(String taskId) async {
    state = const AsyncLoading(); //تعني أن عملية الإضافة بدأت

    state = await AsyncValue.guard(() async {
      await ref.read(tasksRepositoryProvider).deleteTask(taskId);
      try {
        await _analyticsService.logTaskDeleted();
      } catch (_) {}
    });
  }

  Future<void> editTask(TaskModel task) async {
    state = const AsyncLoading();

    try {
      ref.read(tasksRepositoryProvider).updateTask(task);
      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}
