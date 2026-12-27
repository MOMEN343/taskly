import 'package:flutter/material.dart';

import '../../../../core/managers/app_dimensions.dart';
import '../../../../core/managers/app_durations.dart';
import '../../../../core/managers/app_text_styles.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/models/task_model.dart';
import '../managers/task_priority_style.dart';
import '../managers/task_strings.dart';

/// Presentation-only bottom sheet for creating or editing a task.
/// Persistence and error handling are delegated via [onSubmit].
class AddTaskBottomSheet extends StatefulWidget {
  const AddTaskBottomSheet({
    super.key,
    this.task,
    required this.onSubmit,
  });

  final TaskModel? task;
  final Future<void> Function(TaskModel task) onSubmit;

  @override
  State<AddTaskBottomSheet> createState() => _AddTaskBottomSheetState();
}

class _AddTaskBottomSheetState extends State<AddTaskBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  String _selectedCategory = TaskModel.defaultCategories.first;
  TaskPriority _selectedPriority = TaskPriority.medium;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();

    final existingTask = widget.task;
    if (existingTask != null) {
      _titleController.text = existingTask.title;
      _descriptionController.text = existingTask.description ?? '';
      _selectedCategory = existingTask.category;
      _selectedPriority = existingTask.priority;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (_isSaving || !_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final trimmedDescription = _descriptionController.text.trim();
      final task = TaskModel(
        id: widget.task?.id ?? '',
        title: _titleController.text.trim(),
        description: trimmedDescription.isEmpty ? null : trimmedDescription,
        category: _selectedCategory,
        createdAt: widget.task?.createdAt ?? DateTime.now(),
        priority: _selectedPriority,
        isCompleted: widget.task?.isCompleted ?? false,
      );

      await widget.onSubmit(task);
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.task != null;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Padding(
        padding: AppDimensions.horizontalBottomSheetPadding,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: AppDimensions.dragHandleWidth,
                    height: AppDimensions.dragHandleHeight,
                    margin: AppDimensions.dragHandleMargin,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radius2,
                      ),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isEditing
                          ? TaskStrings.editTaskTitle
                          : TaskStrings.createTaskTitle,
                      style: AppTextStyles.sheetTitle,
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.close_rounded,
                        color: AppColors.textSecondary,
                      ),
                      padding: AppDimensions.zeroPadding,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.space20),
                TextFormField(
                  controller: _titleController,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: TaskStrings.taskTitleLabel,
                    hintText: TaskStrings.taskTitleHint,
                    prefixIcon: Icon(Icons.edit_outlined),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return TaskStrings.taskTitleError;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppDimensions.space16),
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 3,
                  textInputAction: TextInputAction.newline,
                  decoration: const InputDecoration(
                    labelText: TaskStrings.descriptionLabel,
                    hintText: TaskStrings.descriptionHint,
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: AppDimensions.space20),
                const Text(
                  TaskStrings.categoryLabel,
                  style: AppTextStyles.captionSemiBold,
                ),
                const SizedBox(height: AppDimensions.space10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: TaskModel.defaultCategories.map((category) {
                      final isSelected = category == _selectedCategory;
                      return Padding(
                        padding: AppDimensions.chipMargin,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radius16,
                          ),
                          onTap: () {
                            setState(() => _selectedCategory = category);
                          },
                          child: AnimatedContainer(
                            duration: AppDurations.chipTransition,
                            padding: AppDimensions.chipPadding,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.surface,
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radius16,
                              ),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.border,
                              ),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: AppColors.primary.withValues(
                                          alpha: AppColors.alphaOverlay,
                                        ),
                                        blurRadius:
                                            AppDimensions.shadowBlurSmall,
                                        offset: AppDimensions.shadowOffsetSmall,
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Text(
                              category,
                              style: isSelected
                                  ? AppTextStyles.chipSelected
                                  : AppTextStyles.chipUnselected,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: AppDimensions.space20),
                const Text(
                  TaskStrings.priorityLabel,
                  style: AppTextStyles.captionSemiBold,
                ),
                const SizedBox(height: AppDimensions.space10),
                Row(
                  children: TaskPriority.values.map((priority) {
                    final isSelected = priority == _selectedPriority;
                    final priorityColor = priority.color;

                    return Expanded(
                      child: Padding(
                        padding: priority == TaskPriority.high
                            ? AppDimensions.zeroPadding
                            : AppDimensions.chipMargin,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radius14,
                          ),
                          onTap: () {
                            setState(() => _selectedPriority = priority);
                          },
                          child: AnimatedContainer(
                            duration: AppDurations.chipTransition,
                            padding: AppDimensions.priorityChipPadding,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? priorityColor.withValues(
                                      alpha: AppColors.alphaMedium,
                                    )
                                  : AppColors.surface,
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radius14,
                              ),
                              border: Border.all(
                                color: isSelected
                                    ? priorityColor
                                    : AppColors.border,
                                width: isSelected
                                    ? AppDimensions.borderWidthFocused
                                    : AppDimensions.borderWidthDefault,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: AppDimensions.dotSize8,
                                  height: AppDimensions.dotSize8,
                                  decoration: BoxDecoration(
                                    color: priorityColor,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: AppDimensions.space6),
                                Text(
                                  priority.label,
                                  style: isSelected
                                      ? AppTextStyles.prioritySelected.copyWith(
                                          color: priorityColor,
                                        )
                                      : AppTextStyles.priorityUnselected,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: AppDimensions.space20),
                SizedBox(
                  width: double.infinity,
                  height: AppDimensions.submitButtonHeight,
                  child: ElevatedButton(
                    onPressed: _isSaving ? null : _handleSubmit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radius16,
                        ),
                      ),
                      elevation: AppDimensions.elevationNone,
                    ),
                    child: _isSaving
                        ? const SizedBox(
                            width: AppDimensions.loaderSizeMedium,
                            height: AppDimensions.loaderSizeMedium,
                            child: CircularProgressIndicator(
                              strokeWidth: AppDimensions.strokeWidthThin,
                              color: AppColors.white,
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.add_task_rounded,
                                size: AppDimensions.iconSize20,
                              ),
                              const SizedBox(width: AppDimensions.space8),
                              Text(
                                isEditing
                                    ? TaskStrings.saveChangesButton
                                    : TaskStrings.addTaskButton,
                                style: AppTextStyles.buttonLabel,
                              ),
                            ],
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
