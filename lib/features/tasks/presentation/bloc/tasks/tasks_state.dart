import 'package:dio/dio.dart';
import 'package:education/features/tasks/domain/entities/task_entity.dart';

sealed class TasksState {}

final class TasksInitial extends TasksState {
  TasksInitial();
}

final class TasksLoading extends TasksState {
  TasksLoading();
}

final class TasksFailed extends TasksState {
  final DioException exception;
  TasksFailed(this.exception);
}

final class TasksListSuccess extends TasksState {
  final List<TaskEntity> tasks;
  TasksListSuccess(this.tasks);
}

final class TaskSuccess extends TasksState {
  final TaskEntity task;
  TaskSuccess(this.task);
}
