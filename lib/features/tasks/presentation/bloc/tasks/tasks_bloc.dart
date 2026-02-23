import 'package:education/core/network/data_state.dart';
import 'package:education/core/resources/use_case.dart';
import 'package:education/features/tasks/domain/usecases/tasks/get_tasks_usecase.dart';
import 'package:education/features/tasks/presentation/bloc/tasks/tasks_event.dart';
import 'package:education/features/tasks/presentation/bloc/tasks/tasks_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TasksBloc extends Bloc<TasksEvent, TasksState> {
  final GetTasksListUsecase _getTasksList;
  final GetTaskUsecase _getTask;
  TasksBloc(this._getTasksList, this._getTask) : super(TasksInitial()) {
    on<GetTasksListEvent>(onGetTasksList);
    on<GetTaskEvent>(onGetTask);
  }

  void onGetTasksList(GetTasksListEvent event, Emitter<TasksState> emit) async {
    emit(TasksLoading());
    final dataState = await _getTasksList(NoParams());
    if (dataState is DataSuccess) {
      emit(TasksListSuccess(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(TasksFailed(dataState.exception!));
    }
  }

  void onGetTask(GetTaskEvent event, Emitter<TasksState> emit) async {
    emit(TasksLoading());
    final dataState = await _getTask(event.id);
    if (dataState is DataSuccess) {
      emit(TaskSuccess(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(TasksFailed(dataState.exception!));
    }
  }
}
