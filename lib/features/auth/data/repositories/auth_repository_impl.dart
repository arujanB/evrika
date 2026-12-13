import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/auth_session_events.dart';
import '../../../../core/network/dio_error_mapper.dart';
import '../../../../core/storage/token_storage.dart';
import '../../domain/entities/login_identifier.dart';
import '../../domain/entities/registration_data.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_data_source.dart';
import '../datasources/auth_remote_data_source.dart';
import '../../domain/demo_account.dart';
import '../mappers/user_mapper.dart';
import '../models/add_user_request_dto.dart';
import '../models/login_request_dto.dart';
import '../models/login_response_dto.dart';
import '../models/user_dto.dart';
import '../models/users_filter_response_dto.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(
    this._remote,
    this._local,
    this._tokens,
    this._events,
  );

  final AuthRemoteDataSource _remote;
  final AuthLocalDataSource _local;
  final TokenStorage _tokens;
  final AuthSessionEvents _events;

  /// Для поиска хватит id и username: остальной профиль придёт при входе.
  static const String filterSelect = 'id,username';

  @override
  Future<Result<User>> login(
    LoginIdentifier identifier,
    String password,
  ) async {
    // DummyJSON входит только по username, поэтому сначала ищем
    // пользователя по email или телефону.
    final (String field, String query) = switch (identifier) {
      EmailIdentifier(:final value) => ('email', value),
      PhoneIdentifier(:final value) => ('phone', value),
    };
    final Result<UsersFilterResponseDto> found = await _request(
      () => _remote.filterUsers(field, query, filterSelect),
    );
    switch (found) {
      case Err(:final failure):
        return Err(failure);
      case Success(:final value):
        if (value.users.isEmpty) {
          // Тот же ответ, что и на неверный пароль.
          return const Err(InvalidCredentialsFailure());
        }
        return _signIn(value.users.first.username, password);
    }
  }

  @override
  Future<Result<User>> register(RegistrationData data) async {
    final (String? email, String? phone) = switch (data.identifier) {
      EmailIdentifier(:final value) => (value, null),
      PhoneIdentifier(:final value) => (null, value),
    };
    final Result<void> added = await _request(
      () => _remote.addUser(
        AddUserRequestDto(
          firstName: data.firstName.trim(),
          lastName: data.lastName.trim(),
          password: data.password,
          email: email,
          phone: phone,
        ),
      ),
    );
    if (added case Err(:final failure)) {
      return Err(failure);
    }
    // `/users/add` ничего не сохраняет, войти под новым пользователем нельзя.
    // Входим под демо-аккаунтом (см. README, «Авторизация»).
    return _signIn(DemoAccount.username, DemoAccount.password);
  }

  @override
  Future<Result<User?>> getCachedUser() async {
    try {
      if (await _tokens.read() == null) {
        return const Success(null);
      }
      final String? json = _local.readUserJson();
      if (json == null) {
        return const Success(null);
      }
      final Object? decoded = jsonDecode(json);
      if (decoded is! Map<String, dynamic>) {
        return const Success(null);
      }
      return Success(UserDto.fromJson(decoded).toEntity());
    } catch (e) {
      // Ошибка хранилища или испорченный JSON.
      return Err(CacheFailure(e));
    }
  }

  @override
  Future<Result<User>> fetchCurrentUser() async {
    final AuthTokens? tokens;
    try {
      tokens = await _tokens.read();
    } catch (e) {
      return Err(CacheFailure(e));
    }
    if (tokens == null) {
      // Гость: в сеть не идём.
      return const Err(UnauthorizedFailure());
    }
    final Result<UserDto> result = await _request(_remote.me);
    switch (result) {
      case Err(:final failure):
        return Err(failure);
      case Success(:final value):
        try {
          await _cacheUser(value);
        } catch (_) {
          // Кэш не обновился — не страшно: профиль с сервера уже есть,
          // а в кэше останется прошлая версия.
        }
        return Success(value.toEntity());
    }
  }

  @override
  Future<Result<void>> logout() async {
    try {
      await _tokens.clear();
      await _local.clear();
      return const Success(null);
    } catch (e) {
      return Err(CacheFailure(e));
    }
  }

  @override
  Stream<void> get sessionExpired => _events.expired;

  /// `/auth/login` → сохранить токены и профиль.
  Future<Result<User>> _signIn(String username, String password) async {
    final Result<LoginResponseDto> result = await _request(
      () => _remote.login(
        LoginRequestDto(username: username, password: password),
      ),
      isLogin: true,
    );
    switch (result) {
      case Err(:final failure):
        return Err(failure);
      case Success(:final value):
        try {
          await _tokens.save(value.toTokens());
          final UserDto user = value.toUserDto();
          await _cacheUser(user);
          return Success(user.toEntity());
        } catch (e) {
          return Err(CacheFailure(e));
        }
    }
  }

  Future<void> _cacheUser(UserDto user) =>
      _local.writeUserJson(jsonEncode(user.toJson()));

  /// Выполнить запрос и превратить исключения в [Failure].
  /// [isLogin]: DummyJSON отвечает 400 на неверный логин или пароль.
  Future<Result<T>> _request<T>(
    Future<T> Function() call, {
    bool isLogin = false,
  }) async {
    try {
      return Success(await call());
    } on DioException catch (e) {
      if (isLogin && e.response?.statusCode == 400) {
        return Err(InvalidCredentialsFailure(e));
      }
      return Err(mapDioException(e));
    } catch (e) {
      // Ответ пришёл, но не в ожидаемом формате (ошибка разбора JSON).
      return Err(ServerFailure(cause: e));
    }
  }
}
