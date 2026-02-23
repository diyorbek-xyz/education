import 'package:dio/dio.dart';

abstract class DataState<T> {
  final T? data;
  final DioException? exception;
  const DataState({this.data, this.exception});
}

class DataSuccess<T> extends DataState<T> {
  const DataSuccess(T data) : super(data: data);
}

class DataLocal<T> extends DataState<T> {
  const DataLocal(T data) : super(data: data);
}

class DataFailed<T> extends DataState<T> {
  DataFailed(DioException exception) : super(exception: exception);
}

DioException exceptionFromResponse(Response response) {
  return DioException(
    requestOptions: response.requestOptions,
    error: response.statusMessage,
    message: response.statusMessage,
    response: response.data,
    type: DioExceptionType.badResponse,
  );
}
