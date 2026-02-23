import 'package:dio/dio.dart';
import 'package:education/core/network/api_response.dart';
import 'package:education/features/tasks/data/models/task/task_model.dart';
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'tasks_api_service.g.dart';

@RestApi()
abstract class TasksApiService {
  factory TasksApiService(Dio dio) = _TasksApiService;

  @GET("/tasks")
  Future<HttpResponse<ApiResponse<List<TaskModel>>>> getAllTasks();

  @GET("/tasks/:id")
  Future<HttpResponse<ApiResponse<TaskModel>>> getOneTask(@Path("id") String id);

  @DELETE("/tasks/:id")
  Future<HttpResponse<void>> deleteTask(@Path("id") String id);

  @POST("/tasks")
  Future<HttpResponse<void>> createTask(@Body() TaskModel task);

  @PUT('/tasks/:id')
  Future<HttpResponse<void>> updateTask(@Path("id") String id, @Body() TaskModel task);
}
