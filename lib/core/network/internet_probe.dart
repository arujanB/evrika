import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import 'api_config.dart';

/// Проверяет, что интернет действительно есть.
///
/// `connectivity_plus` знает только тип подключения (Wi-Fi, мобильная сеть),
/// но Wi-Fi без интернета (например, неоплаченная сеть кафе) он тоже
/// считает подключением. Поэтому подтверждаем маленьким запросом.
abstract interface class InternetProbe {
  Future<bool> hasInternet();
}

/// Делает `GET https://dummyjson.com/test` (ответ около 30 байт).
/// Любой HTTP-ответ означает, что интернет есть; ошибка соединения или таймаут
/// означают, что интернета нет.
@LazySingleton(as: InternetProbe)
class HttpInternetProbe implements InternetProbe {
  HttpInternetProbe(@Named(DioNames.dummyJsonRefresh) this._dio);

  /// Клиент без `AuthInterceptor`: токен для проверки не нужен.
  final Dio _dio;

  static const String path = '/test';

  @override
  Future<bool> hasInternet() async {
    try {
      await _dio.get<Object?>(
        path,
        options: Options(receiveTimeout: const Duration(seconds: 5)),
      );
      return true;
    } on DioException catch (e) {
      // Сервер ответил ошибкой — значит, интернет всё равно есть.
      return e.type == DioExceptionType.badResponse;
    }
  }
}
