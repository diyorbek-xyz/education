import 'dart:io';

import 'package:dio/dio.dart';
import 'package:education/core/network/data_state.dart';
import 'package:education/features/tasks/data/source/local/users_local_service.dart';
import 'package:education/features/tasks/data/source/remote/users_api_service.dart';
import 'package:education/features/tasks/domain/entities/user_entity.dart';
import 'package:education/features/tasks/domain/repository/users_repository.dart';

class UsersRepositoryImpl implements UsersRepository {
  final UsersApiService _apiService;
  final UsersLocalService _localService;
  const UsersRepositoryImpl(this._apiService, this._localService);

  @override
  Future<DataState<bool>> createUser(UserEntity user) {
    throw UnimplementedError();
  }

  @override
  Future<DataState<bool>> deleteUser(String id) {
    throw UnimplementedError();
  }

  @override
  Future<DataState<List<UserEntity>>> getAllUsers() async {
    try {
      final httpResponse = await _apiService.getAllUsers();
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpResponse.data.data);
      } else {
        throw exceptionFromResponse(httpResponse.response);
      }
    } on DioException catch (e) {
      final local = await _localService.getCachedUsers();
      if (local.isNotEmpty) return DataLocal(local);
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<UserEntity>> getOneUser(String id) {
    throw UnimplementedError();
  }

  @override
  Future<DataState<bool>> updateUser(String id, UserEntity user) {
    throw UnimplementedError();
  }
}
