import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';

abstract class ITasksRepository {
  Future<bool> saveTasks(List<Task> tasks);
  Future<List<Task>> loadTasks();
}
