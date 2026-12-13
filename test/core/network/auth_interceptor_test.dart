import 'package:dio/dio.dart';
import 'package:evrika_shop/core/network/auth_session_events.dart';
import 'package:evrika_shop/core/network/interceptors/auth_interceptor.dart';
import 'package:evrika_shop/core/storage/token_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/fake_http_adapter.dart';

class _MockTokenStorage extends Mock implements TokenStorage {}

const AuthTokens _old = (
  accessToken: 'old-access',
  refreshToken: 'old-refresh',
);
const AuthTokens _new = (
  accessToken: 'new-access',
  refreshToken: 'new-refresh',
);

void main() {
  late _MockTokenStorage storage;
  late AuthSessionEvents events;
  late Dio api;
  late Dio refreshDio;

  /// Состояние «сервера» в тесте.
  late String validToken;
  late bool refreshSucceeds;

  setUpAll(() => registerFallbackValue(_old));

  setUp(() {
    storage = _MockTokenStorage();
    events = AuthSessionEvents();
    validToken = 'old-access';
    refreshSucceeds = true;

    // Один «сервер» для обоих клиентов: /auth/refresh и защищённый /auth/me.
    FakeResponse server(RequestOptions o) {
      if (o.path == AuthInterceptor.refreshPath) {
        if (!refreshSucceeds) {
          return (status: 401, body: {'message': 'Invalid refresh token'});
        }
        validToken = _new.accessToken;
        return (
          status: 200,
          body: {
            'accessToken': _new.accessToken,
            'refreshToken': _new.refreshToken,
          },
        );
      }
      if (o.headers['Authorization'] == 'Bearer $validToken') {
        return (status: 200, body: {'id': 1});
      }
      return (status: 401, body: {'message': 'Token Expired!'});
    }

    refreshDio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com'))
      ..httpClientAdapter = FakeHttpAdapter(server);
    api = Dio(BaseOptions(baseUrl: 'https://dummyjson.com'))
      ..httpClientAdapter = FakeHttpAdapter(server)
      ..interceptors.add(AuthInterceptor(storage, refreshDio, events));

    when(() => storage.save(any())).thenAnswer((_) async {});
    when(() => storage.clear()).thenAnswer((_) async {});
  });

  tearDown(() => events.dispose());

  test('добавляет Bearer-токен к запросу', () async {
    when(() => storage.read()).thenAnswer((_) async => _old);

    final Response<Object?> response = await api.get<Object?>('/auth/me');

    expect(response.statusCode, 200);
    expect(
      response.requestOptions.headers['Authorization'],
      'Bearer old-access',
    );
  });

  test('без токенов заголовок не добавляется', () async {
    when(() => storage.read()).thenAnswer((_) async => null);

    await expectLater(
      api.get<Object?>('/auth/me'),
      throwsA(
        isA<DioException>()
            .having((e) => e.response?.statusCode, 'status', 401)
            .having(
              (e) => e.requestOptions.headers.containsKey('Authorization'),
              'has header',
              false,
            ),
      ),
    );
    verifyNever(() => storage.clear());
  });

  test('401 → refresh → сохраняет новые токены и повторяет запрос', () async {
    validToken = 'something-else'; // старый токен истёк
    AuthTokens current = _old;
    when(() => storage.read()).thenAnswer((_) async => current);
    when(() => storage.save(any())).thenAnswer((inv) async {
      current = inv.positionalArguments.first as AuthTokens;
    });

    final Response<Object?> response = await api.get<Object?>('/auth/me');

    expect(response.statusCode, 200);
    expect(response.data, {'id': 1});
    verify(() => storage.save(_new)).called(1);
    final List<RequestOptions> sent =
        (refreshDio.httpClientAdapter as FakeHttpAdapter).requests;
    expect(sent.map((o) => o.path), ['/auth/refresh', '/auth/me']);
    expect(sent.first.data, {
      'refreshToken': 'old-refresh',
      'expiresInMins': 60,
    });
    expect(sent.last.headers['Authorization'], 'Bearer new-access');
  });

  test(
    'refresh не удался → стирает токены, сообщает об истечении, отдаёт 401',
    () async {
      validToken = 'something-else';
      refreshSucceeds = false;
      when(() => storage.read()).thenAnswer((_) async => _old);
      bool expired = false;
      events.expired.listen((_) => expired = true);

      await expectLater(
        api.get<Object?>('/auth/me'),
        throwsA(
          isA<DioException>().having(
            (e) => e.response?.statusCode,
            'status',
            401,
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero); // доставка события из стрима

      verify(() => storage.clear()).called(1);
      verifyNever(() => storage.save(any()));
      expect(expired, isTrue);
    },
  );

  test('401 на /auth/login не запускает refresh', () async {
    when(() => storage.read()).thenAnswer((_) async => null);

    await expectLater(
      api.post<Object?>(AuthInterceptor.loginPath),
      throwsA(isA<DioException>()),
    );

    expect((refreshDio.httpClientAdapter as FakeHttpAdapter).requests, isEmpty);
  });

  test('два параллельных 401 → refresh выполняется один раз', () async {
    validToken = 'something-else';
    AuthTokens current = _old;
    when(() => storage.read()).thenAnswer((_) async => current);
    when(() => storage.save(any())).thenAnswer((inv) async {
      current = inv.positionalArguments.first as AuthTokens;
    });

    final List<Response<Object?>> responses = await Future.wait([
      api.get<Object?>('/auth/me'),
      api.get<Object?>('/auth/me'),
    ]);

    expect(responses.map((r) => r.statusCode), [200, 200]);
    final Iterable<String> refreshCalls =
        (refreshDio.httpClientAdapter as FakeHttpAdapter).requests
            .map((o) => o.path)
            .where((p) => p == AuthInterceptor.refreshPath);
    expect(refreshCalls, hasLength(1));
  });
}
