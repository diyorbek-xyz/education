sealed class TasksEvent {}

final class GetTasksListEvent extends TasksEvent {
  GetTasksListEvent();
}

final class GetTaskEvent extends TasksEvent {
  final String id;
  GetTaskEvent(this.id);
}
