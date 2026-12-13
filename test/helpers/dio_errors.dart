import 'package:dio/dio.dart';

/// `DioException` для тестов репозиториев: тип и, если нужно, HTTP-статус.
DioException dioError(DioExceptionType type, {int? status}) {
  final options = RequestOptions(path: '/');
  return DioException(
    requestOptions: options,
    type: type,
    response: status == null
        ? null
        : Response<Object?>(requestOptions: options, statusCode: status),
  );
}
