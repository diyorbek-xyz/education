import 'package:education/core/network/data_state.dart';
import 'package:education/core/resources/use_case.dart';
import 'package:education/features/tasks/domain/entities/task_entity.dart';
import 'package:education/features/tasks/domain/repository/tasks_repository.dart';

class GetTasksListUsecase extends UseCase<DataState<List<TaskEntity>>, NoParams> {
  TasksRepository repository;
  GetTasksListUsecase(this.repository);

  @override
  Future<DataState<List<TaskEntity>>> call(NoParams params) async {
    return repository.getAllTasks();
  }
}

class GetTaskUsecase extends UseCase<DataState<TaskEntity>, String> {
  TasksRepository repository;
  GetTaskUsecase(this.repository);
  @override
  Future<DataState<TaskEntity>> call(String params) {
    return repository.getOneTask(params);
  }
}