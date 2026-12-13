import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'api_config.dart';
import 'interceptors/logging_interceptor.dart';

/// Создаёт Dio с общими настройками: base URL, таймауты, JSON.
/// Логирование подключается только в debug-сборке.
///
/// Вынесено из `NetworkModule`: injectable регистрирует в DI каждый метод
/// модуля, а эта функция — просто помощник, не зависимость.
Dio createDio(String baseUrl) {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: ApiConfig.connectTimeout,
      receiveTimeout: ApiConfig.receiveTimeout,
      contentType: Headers.jsonContentType,
      responseType: ResponseType.json,
    ),
  );
  if (kDebugMode) {
    dio.interceptors.add(LoggingInterceptor());
  }
  return dio;
}
