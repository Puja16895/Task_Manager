import 'package:hive_flutter/hive_flutter.dart';
import '../models/task_model.dart';

abstract class LocalDataSource {
  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox('tasks');
  }

  Future<void> cacheTasks(List<TaskModel> tasks);
  Future<List<TaskModel>> getCachedTasks();
}

class LocalDataSourceImpl implements LocalDataSource {
  final box = Hive.box('tasks');

  @override
  Future<void> cacheTasks(List<TaskModel> tasks) async {
    await box.put('tasks', tasks.map((e) => e.toJson()).toList());
  }

  @override
  Future<List<TaskModel>> getCachedTasks() async {
    final data = box.get('tasks', defaultValue: []) as List;
    return data
        .map((e) => TaskModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
