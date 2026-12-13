import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../storage/token_storage.dart';
import '../api_config.dart';
import '../auth_session_events.dart';

/// Добавляет токен DummyJSON к запросам и обновляет его при ответе 401.
///
/// Как работает:
/// 1. К каждому запросу добавляет `Authorization: Bearer <accessToken>`.
/// 2. На 401 один раз вызывает `POST /auth/refresh`, сохраняет новую пару
///    токенов и повторяет исходный запрос.
/// 3. Если обновить не удалось — стирает токены, сообщает
///    [AuthSessionEvents.notifyExpired] и пропускает ошибку дальше.
///
/// `QueuedInterceptor` обрабатывает события по очереди. Если одновременно
/// пришли несколько 401, первый обновит токен, а остальные увидят,
/// что токен уже новый, и просто повторят запрос с ним.
///
/// Refresh и повторы идут через отдельный Dio без этого интерсептора,
/// иначе 401 на refresh зациклился бы.
@lazySingleton
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor(
    this._storage,
    @Named(DioNames.dummyJsonRefresh) this._refreshDio,
    this._events,
  );

  final TokenStorage _storage;
  final Dio _refreshDio;
  final AuthSessionEvents _events;

  static const String _header = 'Authorization';
  static const String _retriedKey = 'auth.retried';
  static const String refreshPath = '/auth/refresh';
  static const String loginPath = '/auth/login';

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final AuthTokens? tokens = await _storage.read();
    if (tokens != null) {
      options.headers[_header] = _bearer(tokens.accessToken);
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final RequestOptions request = err.requestOptions;
    final bool shouldRefresh =
        err.response?.statusCode == 401 &&
        request.path != loginPath &&
        request.path != refreshPath &&
        request.extra[_retriedKey] != true;
    if (!shouldRefresh) {
      handler.next(err);
      return;
    }

    final AuthTokens? stored = await _storage.read();
    if (stored == null) {
      // Пользователь не вошёл — обновлять нечего.
      handler.next(err);
      return;
    }

    AuthTokens current = stored;
    // Токен уже обновил другой запрос, пока этот ждал в очереди.
    final bool alreadyRefreshed =
        request.headers[_header] != _bearer(stored.accessToken);
    if (!alreadyRefreshed) {
      final AuthTokens? refreshed = await _refresh(stored.refreshToken);
      if (refreshed == null) {
        await _storage.clear();
        _events.notifyExpired();
        handler.next(err);
        return;
      }
      await _storage.save(refreshed);
      current = refreshed;
    }

    try {
      final Response<Object?> response = await _refreshDio.fetch<Object?>(
        request
          ..headers[_header] = _bearer(current.accessToken)
          ..extra[_retriedKey] = true,
      );
      handler.resolve(response);
    } on DioException catch (e) {
      handler.next(e);
    }
  }

  /// Новая пара токенов или `null`, если сервер отказал или ответ странный.
  Future<AuthTokens?> _refresh(String refreshToken) async {
    try {
      final Response<Map<String, dynamic>> response = await _refreshDio
          .post<Map<String, dynamic>>(
            refreshPath,
            data: {'refreshToken': refreshToken, 'expiresInMins': 60},
          );
      final Map<String, dynamic>? body = response.data;
      final Object? access = body?['accessToken'];
      final Object? refresh = body?['refreshToken'];
      if (access is String && refresh is String) {
        return (accessToken: access, refreshToken: refresh);
      }
      return null;
    } on DioException {
      return null;
    }
  }

  static String _bearer(String token) => 'Bearer $token';
}
