import 'package:education/core/network/data_state.dart';
import 'package:education/features/tasks/domain/entities/user_entity.dart';

abstract class UsersRepository {
  Future<DataState<List<UserEntity>>> getAllUsers();
  Future<DataState<UserEntity>> getOneUser(String id);
  Future<DataState<bool>> createUser(UserEntity user);
  Future<DataState<bool>> deleteUser(String id);
  Future<DataState<bool>> updateUser(String id, UserEntity user);
}
