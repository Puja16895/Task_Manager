import '../repositories/task_repository.dart';

class AddTask {
  final TaskRepository repository;

  AddTask(this.repository);

  Future<void> call(String title) async {
    return await repository.addTask(title);
  }
}
