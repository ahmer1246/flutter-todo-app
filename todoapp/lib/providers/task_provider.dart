import 'package:flutter/widgets.dart';
import 'package:todoapp/models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  List<Task> tasks = [];

  void addTask(Task task) {
    tasks.add(task);
    notifyListeners();
  }

  void deleteTask(index) {
    tasks.removeAt(index);
    notifyListeners();
  }

  void updateTask(String newtitle, int index) {
    if (newtitle.isEmpty) return;
    tasks[index].title = newtitle;
    notifyListeners();
  }

  void toggleComplete(int index) {
    tasks[index].isCompleted = !tasks[index].isCompleted;
    notifyListeners();
  }
}
