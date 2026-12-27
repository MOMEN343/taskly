/// Priority levels for a task. Presentation colors live in `task_priority_style.dart`.
enum TaskPriority {
  low,
  medium,
  high;

  String get label {
    switch (this) {
      case TaskPriority.low:
        return 'Low';
      case TaskPriority.medium:
        return 'Medium';
      case TaskPriority.high:
        return 'High';
    }
  }
}

class TaskModel {
  static const List<String> defaultCategories = [
    'Work',
    'Design',
    'Development',
    'Personal',
    'Study',
  ];

  final String id;
  final String title;
  final String? description;
  final String category;
  final DateTime createdAt;
  final TaskPriority priority;
  final bool isCompleted;

  const TaskModel({
    required this.id,
    required this.title,
    this.description,
    this.category = 'General',
    required this.createdAt,
    this.priority = TaskPriority.medium,
    this.isCompleted = false,
  });

  TaskModel copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    DateTime? createdAt,
    TaskPriority? priority,
    bool? isCompleted,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'createdAt': createdAt,
      'priority': priority.name,
      'isCompleted': isCompleted,
    };
  }

  factory TaskModel.fromMap(String id, Map<String, dynamic> map) {
    return TaskModel(
      id: id,
      title: map['title'] as String,
      description: map['description'] as String?,
      category: map['category'] as String? ?? 'General',
      createdAt: map['createdAt'] as DateTime,
      priority: TaskPriority.values.firstWhere(
        (priority) => priority.name == map['priority'],
        orElse: () => TaskPriority.medium,
      ),
      isCompleted: map['isCompleted'] as bool? ?? false,
    );
  }
}
