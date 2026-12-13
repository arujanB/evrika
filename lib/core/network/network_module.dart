import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import 'api_config.dart';
import 'dio_factory.dart';
import 'interceptors/auth_interceptor.dart';

/// Регистрирует в DI Dio-клиенты: по одному на каждый мок-сервис
/// и служебный клиент DummyJSON для обновления токена.
///
/// Разные клиенты нужны, потому что у сервисов разные base URL,
/// а токен авторизации DummyJSON нельзя отправлять на mockapi.
@module
abstract class NetworkModule {
  /// DummyJSON с токеном. `AuthInterceptor` стоит первым, чтобы лог
  /// показывал запрос уже с заголовком (в логе он замаскирован).
  @lazySingleton
  @Named(DioNames.dummyJson)
  Dio dummyJsonDio(AuthInterceptor auth) =>
      createDio(ApiConfig.dummyJsonBaseUrl)..interceptors.insert(0, auth);

  /// DummyJSON без токена — только для `AuthInterceptor`.
  @lazySingleton
  @Named(DioNames.dummyJsonRefresh)
  Dio get dummyJsonRefreshDio => createDio(ApiConfig.dummyJsonBaseUrl);

  @lazySingleton
  @Named(DioNames.mockApi)
  Dio get mockApiDio => createDio(ApiConfig.mockApiBaseUrl);

  /// События подключения от ОС (см. `ConnectivityNetworkInfo`).
  @lazySingleton
  Connectivity get connectivity => Connectivity();
}
