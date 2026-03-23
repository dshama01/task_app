import 'task_model.dart';

List<TaskModel> _tasks = [
  TaskModel(id: '1', name: 'Task 1'),
  TaskModel(id: '2', name: 'Task 2'),
  TaskModel(id: '3', name: 'Task 3'),
  TaskModel(id: '4', name: 'Task 4'),
];

class TaskRepository {
  List<TaskModel> getTasks() => _tasks;

  List<TaskModel> getReorderedTasks({
    required int oldItemIndex,
    required int oldListIndex,
    required int newItemIndex,
    required int newListIndex,
  }) {
    final reorderedTasks = _tasks.toList();
    final task = reorderedTasks.removeAt(oldItemIndex);
    reorderedTasks.insert(newItemIndex, task);

    _tasks
      ..clear()
      ..addAll(reorderedTasks);

    return reorderedTasks;
  }

  void addTask(TaskModel task) {
    _tasks.add(task);
  }

  void removeTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
  }

  TaskModel? getTaskById(String id) {
    try {
      return _tasks.firstWhere((task) => task.id == id);
    } catch (e) {
      return null;
    }
  }

  void updateTask(TaskModel task) {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _tasks[index] = task;
    }
  }

  void clearAll() {
    _tasks.clear();
  }
}
