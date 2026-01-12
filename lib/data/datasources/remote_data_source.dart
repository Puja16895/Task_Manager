import '../models/task_model.dart';
import '../../core/network/api_client.dart';


abstract class RemoteDataSource {
  Future<List<TaskModel>> getTasks();
  Future<void> addTask(String title);
  Future<void> updateTask(TaskModel task);
  Future<void> deleteTask(int id);
}


class RemoteDataSourceImpl implements RemoteDataSource {
  final ApiClient client;
  RemoteDataSourceImpl(this.client);


  @override
  Future<List<TaskModel>> getTasks() async {
    final data = await client.getTodos();
    return data.take(20).map<TaskModel>((e) => TaskModel.fromJson(e)).toList();
  }


  @override
  Future<void> addTask(String title) => client.addTodo(title);


  @override
  Future<void> updateTask(TaskModel task) =>
      client.updateTodo(task.id, task.completed);


  @override
  Future<void> deleteTask(int id) => client.deleteTodo(id);
}