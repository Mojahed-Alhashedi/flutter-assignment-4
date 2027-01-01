import 'package:get/get.dart';
import 'database_helper.dart';
import 'task_model.dart';

class TaskController extends GetxController {
  var tasks = <Task>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadTasks();
  }

  Future<void> loadTasks() async {
    final loaded = await DatabaseHelper.instance.getTasks();
    tasks.assignAll(loaded);
  }

  Future<void> addTask(String title, String description) async {
    if (title.trim().isEmpty) return;
    final task = Task(
      id: 0,
      title: title.trim(),
      description: description.trim(),
    );
    final id = await DatabaseHelper.instance.insertTask(task);
    tasks.insert(
      0,
      Task(id: id, title: task.title, description: task.description),
    );
  }

  Future<void> updateTask(
    int index,
    String newTitle,
    String newDescription,
  ) async {
    if (newTitle.trim().isEmpty) return;
    tasks[index].title = newTitle.trim();
    tasks[index].description = newDescription.trim();
    await DatabaseHelper.instance.updateTask(tasks[index]);
    tasks.refresh();
  }

  Future<void> deleteTask(int index) async {
    final id = tasks[index].id;
    await DatabaseHelper.instance.deleteTask(id);
    tasks.removeAt(index);
  }

  Future<void> toggleTaskCompletion(int index) async {
    tasks[index].isCompleted = !tasks[index].isCompleted;
    await DatabaseHelper.instance.updateTask(tasks[index]);
    tasks.refresh();
  }
}