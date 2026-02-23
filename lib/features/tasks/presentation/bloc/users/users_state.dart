import 'package:dio/dio.dart';
import 'package:education/features/tasks/domain/entities/user_entity.dart';

sealed class UsersState {}

final class UsersLoading extends UsersState {
  UsersLoading();
}

final class UsersInitial extends UsersState {
  UsersInitial();
}

final class UsersFailed extends UsersState {
  final DioException exception;
  UsersFailed(this.exception);
}

final class UsersListSuccess extends UsersState {
  final List<UserEntity> users;
  UsersListSuccess(this.users);
}

final class UserSuccess extends UsersState {
  final UserEntity user;
  UserSuccess(this.user);
}
