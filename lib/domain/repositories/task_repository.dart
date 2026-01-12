import '../entities/task.dart';


abstract class TaskRepository {
  Future<List<Task>> getTasks();
  Future<void> addTask(String title);
  Future<void> updateTask(Task task);
  Future<void> deleteTask(int id);
}