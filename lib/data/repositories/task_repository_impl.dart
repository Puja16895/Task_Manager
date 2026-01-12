import '../models/task_model.dart';
import '../../core/network/network_info.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/local_data_source.dart';
import '../datasources/remote_data_source.dart';


class TaskRepositoryImpl implements TaskRepository {
  final RemoteDataSource remote;
  final LocalDataSource local;
  final NetworkInfo network;


  TaskRepositoryImpl(this.remote, this.local, this.network);


  @override
  Future<List<Task>> getTasks() async {
    if (await network.isConnected) {
      final tasks = await remote.getTasks();
      await local.cacheTasks(tasks);
      return tasks;
    } else {
      return await local.getCachedTasks();
    }
  }


  @override
  Future<void> addTask(String title) => remote.addTask(title);


  @override
  Future<void> updateTask(Task task) =>
      remote.updateTask(TaskModel(id: task.id, title: task.title, completed: task.completed));


  @override
  Future<void> deleteTask(int id) => remote.deleteTask(id);
}