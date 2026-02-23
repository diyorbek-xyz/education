import 'package:education/core/network/data_state.dart';
import 'package:education/core/resources/use_case.dart';
import 'package:education/features/tasks/domain/usecases/users/get_users_usecase.dart';
import 'package:education/features/tasks/presentation/bloc/users/users_event.dart';
import 'package:education/features/tasks/presentation/bloc/users/users_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UsersBloc extends Bloc<UsersEvent, UsersState> {
  final GetUsersListUsecase _getUsersListUsecase;
  final GetUserUsecase _getUserUsecase;
  UsersBloc(this._getUserUsecase, this._getUsersListUsecase) : super(UsersInitial()) {
    on<GetUsersListEvent>(onGetUsersList);
    on<GetUserEvent>(onGetUser);
  }

  void onGetUsersList(GetUsersListEvent event, Emitter<UsersState> emit) async {
    emit(UsersLoading());
    final dataState = await _getUsersListUsecase(NoParams());
    if (dataState is DataSuccess) {
      emit(UsersListSuccess(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(UsersFailed(dataState.exception!));
    }
  }

  void onGetUser(GetUserEvent event, Emitter<UsersState> emit) async {
    emit(UsersLoading());
    final dataState = await _getUserUsecase(event.id);
    if (dataState is DataSuccess) {
      emit(UserSuccess(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(UsersFailed(dataState.exception!));
    }
  }
}
