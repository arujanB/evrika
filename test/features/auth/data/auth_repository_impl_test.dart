import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/network/auth_session_events.dart';
import 'package:evrika_shop/core/storage/token_storage.dart';
import 'package:evrika_shop/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:evrika_shop/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:evrika_shop/features/auth/domain/demo_account.dart';
import 'package:evrika_shop/features/auth/data/models/add_user_request_dto.dart';
import 'package:evrika_shop/features/auth/data/models/login_request_dto.dart';
import 'package:evrika_shop/features/auth/data/models/login_response_dto.dart';
import 'package:evrika_shop/features/auth/data/models/user_dto.dart';
import 'package:evrika_shop/features/auth/data/models/users_filter_response_dto.dart';
import 'package:evrika_shop/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:evrika_shop/features/auth/domain/entities/login_identifier.dart';
import 'package:evrika_shop/features/auth/domain/entities/registration_data.dart';
import 'package:evrika_shop/features/auth/domain/entities/user.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements AuthRemoteDataSource {}

class _MockLocal extends Mock implements AuthLocalDataSource {}

class _MockTokens extends Mock implements TokenStorage {}

const _email = 'emily.johnson@x.dummyjson.com';
const _tokens = (accessToken: 'access', refreshToken: 'refresh');

const _loginResponse = LoginResponseDto(
  accessToken: 'access',
  refreshToken: 'refresh',
  id: 1,
  username: 'emilys',
  firstName: 'Emily',
  lastName: 'Johnson',
  email: _email,
  image: 'https://dummyjson.com/icon/emilys/128',
);

const _user = User(
  id: 1,
  username: 'emilys',
  firstName: 'Emily',
  lastName: 'Johnson',
  email: _email,
  imageUrl: 'https://dummyjson.com/icon/emilys/128',
);

const _found = UsersFilterResponseDto(
  users: [UserDto(id: 1, username: 'emilys')],
);

DioException _dioError(DioExceptionType type, {int? status}) {
  final options = RequestOptions(path: '/');
  return DioException(
    requestOptions: options,
    type: type,
    response: status == null
        ? null
        : Response<Object?>(requestOptions: options, statusCode: status),
  );
}

void main() {
  late _MockRemote remote;
  late _MockLocal local;
  late _MockTokens tokens;
  late AuthSessionEvents events;
  late AuthRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(const LoginRequestDto(username: '', password: ''));
    registerFallbackValue(
      const AddUserRequestDto(firstName: '', lastName: '', password: ''),
    );
    registerFallbackValue(_tokens);
  });

  setUp(() {
    remote = _MockRemote();
    local = _MockLocal();
    tokens = _MockTokens();
    events = AuthSessionEvents();
    repository = AuthRepositoryImpl(remote, local, tokens, events);

    when(() => tokens.save(any())).thenAnswer((_) async {});
    when(() => tokens.clear()).thenAnswer((_) async {});
    when(() => local.writeUserJson(any())).thenAnswer((_) async {});
    when(() => local.clear()).thenAnswer((_) async {});
    when(() => remote.login(any())).thenAnswer((_) async => _loginResponse);
  });

  tearDown(() => events.dispose());

  group('login', () {
    test('email: ищет по key=email, входит найденным username, '
        'сохраняет токены и кэш', () async {
      when(() => remote.filterUsers('email', _email, any()))
          .thenAnswer((_) async => _found);

      final result = await repository.login(
        const LoginIdentifier.email(_email),
        'emilyspass',
      );

      expect((result as Success<User>).value, _user);
      verify(
        () => remote.filterUsers(
          'email',
          _email,
          AuthRepositoryImpl.filterSelect,
        ),
      ).called(1);
      verify(
        () => remote.login(
          const LoginRequestDto(username: 'emilys', password: 'emilyspass'),
        ),
      ).called(1);
      verify(() => tokens.save(_tokens)).called(1);
      final String cached =
          verify(() => local.writeUserJson(captureAny())).captured.single
              as String;
      expect(
        UserDto.fromJson(jsonDecode(cached) as Map<String, dynamic>).username,
        'emilys',
      );
    });

    test('телефон: ищет по key=phone', () async {
      when(() => remote.filterUsers('phone', '+81 965-431-3024', any()))
          .thenAnswer((_) async => _found);

      final result = await repository.login(
        const LoginIdentifier.phone('+81 965-431-3024'),
        'emilyspass',
      );

      expect(result, isA<Success<User>>());
    });

    test('пользователь не найден → InvalidCredentialsFailure, '
        'без /auth/login', () async {
      when(() => remote.filterUsers(any(), any(), any()))
          .thenAnswer((_) async => const UsersFilterResponseDto());

      final result = await repository.login(
        const LoginIdentifier.email('nobody@mail.kz'),
        'secret1',
      );

      expect((result as Err<User>).failure, isA<InvalidCredentialsFailure>());
      verifyNever(() => remote.login(any()));
      verifyNever(() => tokens.save(any()));
    });

    test('400 на /auth/login → InvalidCredentialsFailure', () async {
      when(() => remote.filterUsers(any(), any(), any()))
          .thenAnswer((_) async => _found);
      when(() => remote.login(any())).thenThrow(
        _dioError(DioExceptionType.badResponse, status: 400),
      );

      final result = await repository.login(
        const LoginIdentifier.email(_email),
        'wrong',
      );

      expect((result as Err<User>).failure, isA<InvalidCredentialsFailure>());
      verifyNever(() => tokens.save(any()));
    });

    test('нет сети → NetworkFailure', () async {
      when(() => remote.filterUsers(any(), any(), any()))
          .thenThrow(_dioError(DioExceptionType.connectionError));

      final result = await repository.login(
        const LoginIdentifier.email(_email),
        'emilyspass',
      );

      expect((result as Err<User>).failure, isA<NetworkFailure>());
    });

    test('ошибка сохранения токенов → CacheFailure', () async {
      when(() => remote.filterUsers(any(), any(), any()))
          .thenAnswer((_) async => _found);
      when(() => tokens.save(any())).thenThrow(Exception('keychain'));

      final result = await repository.login(
        const LoginIdentifier.email(_email),
        'emilyspass',
      );

      expect((result as Err<User>).failure, isA<CacheFailure>());
    });
  });

  group('register', () {
    const data = RegistrationData(
      firstName: ' Айгерим ',
      lastName: 'Сапарова',
      identifier: LoginIdentifier.phone('+7 701-123-4567'),
      password: 'secret1',
    );

    test('/users/add с телефоном, затем вход демо-аккаунтом', () async {
      when(() => remote.addUser(any())).thenAnswer((_) async {});

      final result = await repository.register(data);

      expect((result as Success<User>).value, _user);
      verify(
        () => remote.addUser(
          const AddUserRequestDto(
            firstName: 'Айгерим',
            lastName: 'Сапарова',
            password: 'secret1',
            phone: '+7 701-123-4567',
          ),
        ),
      ).called(1);
      verify(
        () => remote.login(
          const LoginRequestDto(
            username: DemoAccount.username,
            password: DemoAccount.password,
          ),
        ),
      ).called(1);
      verifyNever(() => remote.filterUsers(any(), any(), any()));
    });

    test('ошибка /users/add → вход не вызывается', () async {
      when(() => remote.addUser(any()))
          .thenThrow(_dioError(DioExceptionType.receiveTimeout));

      final result = await repository.register(data);

      expect((result as Err<User>).failure, isA<NetworkFailure>());
      verifyNever(() => remote.login(any()));
    });
  });

  group('getCachedUser', () {
    test('нет токенов → null, кэш не читаем', () async {
      when(() => tokens.read()).thenAnswer((_) async => null);

      final result = await repository.getCachedUser();

      expect((result as Success<User?>).value, isNull);
      verifyNever(() => local.readUserJson());
    });

    test('токены есть → профиль из кэша', () async {
      when(() => tokens.read()).thenAnswer((_) async => _tokens);
      when(() => local.readUserJson())
          .thenReturn(jsonEncode(_loginResponse.toJsonUser()));

      final result = await repository.getCachedUser();

      expect((result as Success<User?>).value, _user);
    });

    test('испорченный JSON → CacheFailure', () async {
      when(() => tokens.read()).thenAnswer((_) async => _tokens);
      when(() => local.readUserJson()).thenReturn('{oops');

      final result = await repository.getCachedUser();

      expect((result as Err<User?>).failure, isA<CacheFailure>());
    });
  });

  group('fetchCurrentUser', () {
    test('гость → UnauthorizedFailure без запроса', () async {
      when(() => tokens.read()).thenAnswer((_) async => null);

      final result = await repository.fetchCurrentUser();

      expect((result as Err<User>).failure, isA<UnauthorizedFailure>());
      verifyNever(() => remote.me());
    });

    test('успех → профиль и обновлённый кэш', () async {
      when(() => tokens.read()).thenAnswer((_) async => _tokens);
      when(() => remote.me()).thenAnswer(
        (_) async => const UserDto(
          id: 1,
          username: 'emilys',
          firstName: 'Emily',
          lastName: 'Johnson',
          email: _email,
          image: 'https://dummyjson.com/icon/emilys/128',
        ),
      );

      final result = await repository.fetchCurrentUser();

      expect((result as Success<User>).value, _user);
      verify(() => local.writeUserJson(any())).called(1);
    });

    test('401 → UnauthorizedFailure', () async {
      when(() => tokens.read()).thenAnswer((_) async => _tokens);
      when(() => remote.me()).thenThrow(
        _dioError(DioExceptionType.badResponse, status: 401),
      );

      final result = await repository.fetchCurrentUser();

      expect((result as Err<User>).failure, isA<UnauthorizedFailure>());
    });
  });

  test('logout чистит токены и кэш', () async {
    final result = await repository.logout();

    expect(result, isA<Success<void>>());
    verify(() => tokens.clear()).called(1);
    verify(() => local.clear()).called(1);
  });

  test('sessionExpired пробрасывает событие AuthSessionEvents', () async {
    final expectation = expectLater(repository.sessionExpired, emits(null));

    events.notifyExpired();

    await expectation;
  });
}

extension on LoginResponseDto {
  /// Профиль в том виде, в каком репозиторий кладёт его в кэш.
  Map<String, dynamic> toJsonUser() => UserDto(
    id: id,
    username: username,
    firstName: firstName,
    lastName: lastName,
    email: email,
    image: image,
  ).toJson();
}
