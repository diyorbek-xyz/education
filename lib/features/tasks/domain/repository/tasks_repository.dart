import 'package:education/core/network/data_state.dart';
import 'package:education/features/tasks/domain/entities/task_entity.dart';

abstract class TasksRepository {
  Future<DataState<List<TaskEntity>>> getAllTasks();
  Future<DataState<TaskEntity>> getOneTask(String id);
  Future<DataState<bool>> createTask(TaskEntity task);
  Future<DataState<bool>> updateTask(String id, TaskEntity task);
  Future<DataState<bool>> deleteTask(String id);
}
