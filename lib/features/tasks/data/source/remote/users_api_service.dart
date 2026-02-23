import 'package:dio/dio.dart';
import 'package:education/core/network/api_response.dart';
import 'package:education/features/tasks/data/models/user/user_model.dart';
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'users_api_service.g.dart';

@RestApi()
abstract class UsersApiService {
  factory UsersApiService(Dio dio) = _UsersApiService;

  @GET('/users')
  Future<HttpResponse<ApiResponse<List<UserModel>>>> getAllUsers();

  @GET('/users/:id')
  Future<HttpResponse<ApiResponse<UserModel>>> getUser(@Path("id") String id);
}
