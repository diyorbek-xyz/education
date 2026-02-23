import 'package:education/core/network/data_state.dart';
import 'package:education/core/resources/use_case.dart';
import 'package:education/features/tasks/domain/entities/user_entity.dart';
import 'package:education/features/tasks/domain/repository/users_repository.dart';

class GetUsersListUsecase extends UseCase<DataState<List<UserEntity>>, NoParams> {
  final UsersRepository repository;
  GetUsersListUsecase(this.repository);

  @override
  Future<DataState<List<UserEntity>>> call(NoParams params) {
    return repository.getAllUsers();
  }
}

class GetUserUsecase extends UseCase<DataState<UserEntity>, String> {
  final UsersRepository repository;
  GetUserUsecase(this.repository);

  @override
  Future<DataState<UserEntity>> call(String params) {
    return repository.getOneUser(params);
  }
}
