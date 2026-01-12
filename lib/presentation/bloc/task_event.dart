abstract class TaskEvent {}

class LoadTasksEvent extends TaskEvent {}

class AddTaskEvent extends TaskEvent {
  final String title;
  AddTaskEvent(this.title);
}

class ToggleTaskEvent extends TaskEvent {
  final int index;
  ToggleTaskEvent(this.index);
}

class DeleteTaskEvent extends TaskEvent {
  final int id;
  DeleteTaskEvent(this.id);
}


class SearchTaskEvent extends TaskEvent {
  final String query;
  SearchTaskEvent(this.query);
}
