import 'package:dio/dio.dart';
import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/network/dio_error_mapper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final RequestOptions options = RequestOptions(path: '/products');

  DioException error(DioExceptionType type, {int? status}) => DioException(
        requestOptions: options,
        type: type,
        response: status == null
            ? null
            : Response<Object?>(requestOptions: options, statusCode: status),
      );

  group('mapDioException', () {
    for (final DioExceptionType type in [
      DioExceptionType.connectionTimeout,
      DioExceptionType.sendTimeout,
      DioExceptionType.receiveTimeout,
      DioExceptionType.transformTimeout,
      DioExceptionType.connectionError,
    ]) {
      test('${type.name} → NetworkFailure', () {
        expect(mapDioException(error(type)), isA<NetworkFailure>());
      });
    }

    test('401 → UnauthorizedFailure', () {
      final Failure failure =
          mapDioException(error(DioExceptionType.badResponse, status: 401));

      expect(failure, isA<UnauthorizedFailure>());
    });

    test('404 → ServerFailure с кодом', () {
      final Failure failure =
          mapDioException(error(DioExceptionType.badResponse, status: 404));

      expect(failure, isA<ServerFailure>());
      expect((failure as ServerFailure).statusCode, 404);
    });

    test('500 → ServerFailure с кодом', () {
      final Failure failure =
          mapDioException(error(DioExceptionType.badResponse, status: 500));

      expect((failure as ServerFailure).statusCode, 500);
    });

    test('unknown без ответа → ServerFailure без кода', () {
      final Failure failure = mapDioException(error(DioExceptionType.unknown));

      expect((failure as ServerFailure).statusCode, isNull);
    });

    test('исходное исключение сохраняется в cause', () {
      final DioException e = error(DioExceptionType.connectionError);

      expect(mapDioException(e).cause, same(e));
    });
  });
}
