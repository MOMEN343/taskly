import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/models/task_model.dart';

/// Keeps UI color mapping outside the data layer model.
extension TaskPriorityColor on TaskPriority {
  Color get color {
    return switch (this) {
      TaskPriority.high => AppColors.error,
      TaskPriority.medium => AppColors.warning,
      TaskPriority.low => AppColors.success,
    };
  }
}
