import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth_training/features/tasks/data/models/task_model.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TasksRepository {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  TasksRepository(this._firestore, this._auth);

  CollectionReference<Map<String, dynamic>> get _tasksCollection {
    final user = _auth.currentUser;

    if (user == null) {
      throw StateError('No authenticated user found.');
    }

    return _firestore.collection('users').doc(user.uid).collection('tasks');
  }

  void addTask(TaskModel task) {
    _tasksCollection.add(task.toMap()).then(
      (_) {
        debugPrint('Task synced with Firestore');
      },
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('Task sync failed: $error');
      },
    );
  }

  Stream<List<TaskModel>> watchTasks() {
    return _tasksCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((document) {
        final data = document.data();

        return TaskModel.fromMap(document.id, {...data, 'createdAt' : (data['createdAt'] as Timestamp).toDate()});
      }).toList();
    });
  }
  /*
  snapshots():
  لا تجلب البيانات مرة واحدة فقط؛ بل تنشئ ستريم يستمع لتغييرات المجموعة
مثلًا:
- أُضيفت مهمة → يصل تحديث.
- حُذفت مهمة → يصل تحديث.
- عُدّلت مهمة → يصل تحديث.

ثم نحوّل كل Document إلى TaskModel.
  */

  Future<void> updateTaskCompletion({
    required String taskId,
    required bool isCompleted,
  }) async {
    await _tasksCollection.doc(taskId).update({
      'isCompleted': isCompleted,
    });
  }

  Future<void> deleteTask(String taskId) async {
    await _tasksCollection.doc(taskId).delete();
  }  

  void updateTask(TaskModel task) {
    _tasksCollection.doc(task.id).update(task.toMap()).then(
      (_) => debugPrint('Task update synced with Firestore'),
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('Task update failed: $error');
      },
    );
  }
}
