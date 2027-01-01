import 'task_model.dart';
import 'package:get/get.dart';

class TaskController extends GetxController {
  int _nextId = 1;
  var tasks = <Task>[].obs;

  void addTask(String title, String description) {
    if (title.trim().isEmpty) {
      return;
    }
    tasks.add(
      Task(
        id: _nextId++,
        title: title.trim(),
        description: description.trim(),
        isCompleted: false,
      ),
    );
  }

  void updateTask(int index, String newTitle, String newDescription) {
    if (newTitle.trim().isEmpty) {
      return;
    }
    tasks[index].title = newTitle.trim();
    tasks[index].description = newDescription.trim();
    tasks.refresh(); 
  }

  void deleteTask(int index) {
    tasks.removeAt(index);
  }

  void toggleTaskCompletion(int index) {
    tasks[index].isCompleted = !tasks[index].isCompleted;
    tasks.refresh(); 
  }

}
