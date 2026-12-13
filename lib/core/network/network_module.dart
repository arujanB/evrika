import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import 'api_config.dart';
import 'dio_factory.dart';

/// Регистрирует в DI два Dio-клиента: по одному на каждый мок-сервис.
///
/// Разные клиенты нужны, потому что у сервисов разные base URL,
/// а токен авторизации DummyJSON нельзя отправлять на mockapi.
@module
abstract class NetworkModule {
  @lazySingleton
  @Named(DioNames.dummyJson)
  Dio get dummyJsonDio => createDio(ApiConfig.dummyJsonBaseUrl);

  @lazySingleton
  @Named(DioNames.mockApi)
  Dio get mockApiDio => createDio(ApiConfig.mockApiBaseUrl);
}
