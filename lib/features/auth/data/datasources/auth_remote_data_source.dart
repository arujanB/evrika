import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/network/api_config.dart';
import '../models/add_user_request_dto.dart';
import '../models/login_request_dto.dart';
import '../models/login_response_dto.dart';
import '../models/user_dto.dart';
import '../models/users_filter_response_dto.dart';

part 'auth_remote_data_source.g.dart';

/// Эндпоинты авторизации DummyJSON. Код запросов генерирует retrofit.
///
/// Клиент `dummyJson` с `AuthInterceptor`: `/auth/me` уходит с токеном.
/// Гостю токен не добавляется — его просто нет в хранилище.
@lazySingleton
@RestApi()
abstract class AuthRemoteDataSource {
  @factoryMethod
  factory AuthRemoteDataSource(@Named(DioNames.dummyJson) Dio dio) =
      _AuthRemoteDataSource;

  /// Поиск по точному совпадению поля: `key=email` или `key=phone`.
  @GET('/users/filter')
  Future<UsersFilterResponseDto> filterUsers(
    @Query('key') String key,
    @Query('value') String value,
    @Query('select') String select,
  );

  @POST('/auth/login')
  Future<LoginResponseDto> login(@Body() LoginRequestDto body);

  @GET('/auth/me')
  Future<UserDto> me();

  /// Имитация: DummyJSON отвечает `id: 209`, но ничего не сохраняет.
  @POST('/users/add')
  Future<void> addUser(@Body() AddUserRequestDto body);
}
