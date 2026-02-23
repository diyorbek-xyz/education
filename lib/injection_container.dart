import 'package:dio/dio.dart';
import 'package:education/features/tasks/data/repository/tasks_repository_impl.dart';
import 'package:education/features/tasks/data/repository/users_repository_impl.dart';
import 'package:education/features/tasks/data/source/local/tasks_local_service.dart';
import 'package:education/features/tasks/data/source/local/users_local_service.dart';
import 'package:education/features/tasks/data/source/remote/tasks_api_service.dart';
import 'package:education/features/tasks/data/source/remote/users_api_service.dart';
import 'package:education/features/tasks/domain/repository/tasks_repository.dart';
import 'package:education/features/tasks/domain/repository/users_repository.dart';
import 'package:education/features/tasks/domain/usecases/tasks/get_tasks_usecase.dart';
import 'package:education/features/tasks/domain/usecases/users/get_users_usecase.dart';
import 'package:education/features/tasks/presentation/bloc/tasks/tasks_bloc.dart';
import 'package:education/features/tasks/presentation/bloc/users/users_bloc.dart';
import 'package:education/hive_registrar.g.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';

final sl = GetIt.instance;
final dio = Dio(BaseOptions(baseUrl: "http://localhost:8000", contentType: "application/json"));

Future<void> initializeDependencies() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Hive.initFlutter();
  Hive.registerAdapters();
  await initializeDateFormatting('uz');

  sl.registerSingleton<Dio>(dio);
  sl.registerSingleton<DotEnv>(dotenv);

  sl.registerSingleton<UsersApiService>(UsersApiService(sl()));
  sl.registerSingleton<TasksApiService>(TasksApiService(sl()));

  sl.registerSingleton<TasksLocalService>(TasksLocalServiceImpl());
  sl.registerSingleton<UsersLocalService>(UsersLocalServiceImpl());

  sl.registerSingleton<TasksRepository>(TasksRepositoryImpl(sl(), sl()));
  sl.registerSingleton<UsersRepository>(UsersRepositoryImpl(sl(), sl()));

  sl.registerSingleton<GetTaskUsecase>(GetTaskUsecase(sl()));
  sl.registerSingleton<GetTasksListUsecase>(GetTasksListUsecase(sl()));

  sl.registerSingleton<GetUsersListUsecase>(GetUsersListUsecase(sl()));
  sl.registerSingleton<GetUserUsecase>(GetUserUsecase(sl()));

  sl.registerSingleton<TasksBloc>(TasksBloc(sl(), sl()));
  sl.registerSingleton<UsersBloc>(UsersBloc(sl(), sl()));
}
