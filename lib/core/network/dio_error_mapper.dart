import 'package:dio/dio.dart';

import '../error/failure.dart';

/// Превращает исключение Dio в [Failure].
///
/// Репозитории ловят `DioException` и отдают наверх `Err(mapDioException(e))`,
/// поэтому исключения не выходят за пределы слоя data.
Failure mapDioException(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
    case DioExceptionType.connectionError:
      return NetworkFailure(e);
    case DioExceptionType.badResponse:
      final int? status = e.response?.statusCode;
      if (status == 401) {
        return UnauthorizedFailure(e);
      }
      return ServerFailure(statusCode: status, cause: e);
    case DioExceptionType.badCertificate:
    case DioExceptionType.cancel:
    case DioExceptionType.unknown:
      return ServerFailure(statusCode: e.response?.statusCode, cause: e);
  }
}
