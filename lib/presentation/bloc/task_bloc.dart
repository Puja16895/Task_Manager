import 'package:flutter_bloc/flutter_bloc.dart';
import 'task_event.dart';
import 'task_state.dart';
import '../../domain/entities/task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/update_task.dart';
import '../../domain/usecases/delete_task.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final GetTasks getTasks;
  final AddTask addTask;
  final UpdateTask updateTask;
  final DeleteTask deleteTask;

  List<Task> _allTasks = [];
  List<Task> _visibleTasks = [];

  TaskBloc({
    required this.getTasks,
    required this.addTask,
    required this.updateTask,
    required this.deleteTask,
  }) : super(TaskLoading()) {


    on<LoadTasksEvent>((event, emit) async {
      emit(TaskLoading());

      final fetched = await getTasks();

      _allTasks = fetched
          .map((t) => Task(
        id: t.id,
        title: t.title,
        completed: t.completed,
      ))
          .toList();

      _visibleTasks = List.from(_allTasks);
      emit(TaskLoaded(_visibleTasks));
    });


    on<AddTaskEvent>((event, emit) async {
      final newTask = Task(
        id: DateTime.now().millisecondsSinceEpoch,
        title: event.title,
        completed: false,
      );

      _allTasks.insert(0, newTask);
      _visibleTasks = List.from(_allTasks);
      emit(TaskLoaded(_visibleTasks));

      await addTask(event.title);
    });


    on<ToggleTaskEvent>((event, emit) async {
      final task = _visibleTasks[event.index];

      final updated = Task(
        id: task.id,
        title: task.title,
        completed: !task.completed,
      );

      await updateTask(updated);

      final realIndex =
      _allTasks.indexWhere((t) => t.id == updated.id);
      if (realIndex != -1) {
        _allTasks[realIndex] = updated;
      }

      _visibleTasks[event.index] = updated;
      emit(TaskLoaded(List.from(_visibleTasks)));
    });


    on<DeleteTaskEvent>((event, emit) async {
      await deleteTask(event.id);

      _allTasks.removeWhere((t) => t.id == event.id);
      _visibleTasks.removeWhere((t) => t.id == event.id);

      emit(TaskLoaded(List.from(_visibleTasks)));
    });


    on<SearchTaskEvent>((event, emit) {
      if (event.query.isEmpty) {
        _visibleTasks = List.from(_allTasks);
      } else {
        _visibleTasks = _allTasks
            .where((t) =>
            t.title.toLowerCase().contains(event.query.toLowerCase()))
            .toList();
      }
      emit(TaskLoaded(List.from(_visibleTasks)));
    });
  }
}
