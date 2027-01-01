import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'task_controller.dart';


Future<void> showTaskDialog({
  required TaskController taskController,
  int? taskIndex,
}) async {
  // Implementation for showing the task dialog
  final isEdit = taskIndex != null;
  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController(
    text: isEdit ? taskController.tasks[taskIndex].title : '',
  );
  final descriptionController = TextEditingController(
    text: isEdit ? taskController.tasks[taskIndex].description : '',
  );

  await Get.dialog(
    AlertDialog(
      title: Text(isEdit ? 'Edit Task' : 'Add Task'),
      content: Form(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Title'),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a title';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: descriptionController,
              decoration: const InputDecoration(labelText: 'Description'),
              maxLines: 3,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Get.back();
          },
          child: Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (formKey.currentState!.validate()) {
              if (isEdit) {
                taskController.updateTask(
                  taskIndex,
                  titleController.text,
                  descriptionController.text,
                );
              } else {
                taskController.addTask(
                  titleController.text,
                  descriptionController.text,
                );
              }
              Get.back();
            }
          },
          child: Text(isEdit ? 'Save' : 'Add'),
        ),
      ],
    ),
  );

  await Future.delayed(const Duration(milliseconds: 300));
  titleController.dispose();
  descriptionController.dispose();
}