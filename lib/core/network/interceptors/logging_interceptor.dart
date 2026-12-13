import 'dart:developer' as developer;

import 'package:dio/dio.dart';

/// Пишет запросы и ответы в лог (`dart:developer`, виден в DevTools и консоли IDE).
///
/// Подключается только в debug-сборке (см. `NetworkModule`).
/// Секреты маскируются: заголовок `Authorization`, поля `password`,
/// `accessToken`, `refreshToken`.
class LoggingInterceptor extends Interceptor {
  LoggingInterceptor({void Function(String message)? logger})
    : _log = logger ?? _defaultLog;

  final void Function(String message) _log;

  static const String _mask = '***';
  static const Set<String> _secretKeys = {
    'password',
    'accessToken',
    'refreshToken',
  };

  static void _defaultLog(String message) =>
      developer.log(message, name: 'http');

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final Map<String, Object?> headers = {...options.headers};
    if (headers.containsKey('Authorization')) {
      headers['Authorization'] = _mask;
    }
    _log(
      '→ ${options.method} ${options.uri}'
      '${headers.isEmpty ? '' : '\n  headers: $headers'}'
      '${options.data == null ? '' : '\n  body: ${maskSecrets(options.data)}'}',
    );
    handler.next(options);
  }

  @override
  void onResponse(
    Response<Object?> response,
    ResponseInterceptorHandler handler,
  ) {
    _log(
      '← ${response.statusCode} ${response.requestOptions.method} '
      '${response.requestOptions.uri}\n  body: ${maskSecrets(response.data)}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _log(
      '✕ ${err.requestOptions.method} ${err.requestOptions.uri}: '
      '${err.type.name} ${err.response?.statusCode ?? ''} ${err.message ?? ''}',
    );
    handler.next(err);
  }

  /// Возвращает копию [data], где значения секретных полей заменены на `***`.
  /// Рекурсивно проходит по вложенным Map и List.
  static Object? maskSecrets(Object? data) {
    if (data is Map) {
      return {
        for (final MapEntry<Object?, Object?> e in data.entries)
          e.key: _secretKeys.contains(e.key) ? _mask : maskSecrets(e.value),
      };
    }
    if (data is List) {
      return [for (final Object? item in data) maskSecrets(item)];
    }
    return data;
  }
}
