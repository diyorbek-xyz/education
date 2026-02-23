import 'dart:io';
import 'package:dio/dio.dart';
import 'package:education/core/network/data_state.dart';
import 'package:education/features/tasks/data/source/local/tasks_local_service.dart';
import 'package:education/features/tasks/data/source/remote/tasks_api_service.dart';
import 'package:education/features/tasks/domain/entities/task_entity.dart';
import 'package:education/features/tasks/domain/repository/tasks_repository.dart';

class TasksRepositoryImpl implements TasksRepository {
  final TasksApiService _apiService;
  final TasksLocalService _localService;
  const TasksRepositoryImpl(this._apiService, this._localService);

  @override
  Future<DataState<bool>> createTask(TaskEntity user) {
    throw UnimplementedError();
  }

  @override
  Future<DataState<bool>> deleteTask(String id) {
    throw UnimplementedError();
  }

  @override
  Future<DataState<List<TaskEntity>>> getAllTasks() async {
    try {
      final httpResponse = await _apiService.getAllTasks();
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpResponse.data.data);
      } else {
        throw exceptionFromResponse(httpResponse.response);
      }
    } on DioException catch (e) {
      final local = await _localService.getCachedTasks();
      if (local.isNotEmpty) return DataLocal(local);
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<TaskEntity>> getOneTask(String id) {
    throw UnimplementedError();
  }

  @override
  Future<DataState<bool>> updateTask(String id, TaskEntity user) {
    throw UnimplementedError();
  }
}
