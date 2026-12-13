import 'dart:async';

import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/auth/domain/entities/user.dart';
import 'package:evrika_shop/features/auth/domain/usecases/get_cached_user.dart';
import 'package:evrika_shop/features/auth/domain/usecases/logout.dart';
import 'package:evrika_shop/features/auth/domain/usecases/refresh_current_user.dart';
import 'package:evrika_shop/features/auth/domain/usecases/watch_session_expired.dart';
import 'package:evrika_shop/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:evrika_shop/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetCachedUser extends Mock implements GetCachedUser {}

class _MockRefreshCurrentUser extends Mock implements RefreshCurrentUser {}

class _MockLogout extends Mock implements Logout {}

class _MockWatchSessionExpired extends Mock implements WatchSessionExpired {}

const _cached = User(
  id: 1,
  username: 'emilys',
  firstName: 'Emily',
  lastName: 'Johnson',
  email: 'emily.johnson@x.dummyjson.com',
);
final _fresh = _cached.copyWith(firstName: 'Emilia');

void main() {
  late _MockGetCachedUser getCachedUser;
  late _MockRefreshCurrentUser refreshCurrentUser;
  late _MockLogout logout;
  late StreamController<void> expired;
  late AuthCubit cubit;

  setUp(() {
    getCachedUser = _MockGetCachedUser();
    refreshCurrentUser = _MockRefreshCurrentUser();
    logout = _MockLogout();
    expired = StreamController<void>.broadcast();
    final watch = _MockWatchSessionExpired();
    when(() => watch()).thenAnswer((_) => expired.stream);
    when(() => logout()).thenAnswer((_) async => const Success(null));
    cubit = AuthCubit(getCachedUser, refreshCurrentUser, logout, watch);
  });

  tearDown(() async {
    await cubit.close();
    await expired.close();
  });

  test('начальное состояние — unknown', () {
    expect(cubit.state, const AuthState.unknown());
  });

  group('restoreSession', () {
    test('кэш → сразу вошли, затем профиль обновляется с сервера', () async {
      when(() => getCachedUser())
          .thenAnswer((_) async => const Success(_cached));
      when(() => refreshCurrentUser()).thenAnswer((_) async => Success(_fresh));

      final states = <AuthState>[];
      final sub = cubit.stream.listen(states.add);
      await cubit.restoreSession();
      // События стрима доставляются асинхронно — даём им дойти.
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();

      expect(states, [
        const AuthState.authenticated(_cached),
        AuthState.authenticated(_fresh),
      ]);
    });

    test('гость (нет кэша, 401) → unauthenticated без баннера', () async {
      when(() => getCachedUser()).thenAnswer((_) async => const Success(null));
      when(() => refreshCurrentUser())
          .thenAnswer((_) async => const Err(UnauthorizedFailure()));

      await cubit.restoreSession();

      expect(cubit.state, const AuthState.unauthenticated());
    });

    test('был кэш, но сессия истекла → выход и sessionExpired', () async {
      when(() => getCachedUser())
          .thenAnswer((_) async => const Success(_cached));
      when(() => refreshCurrentUser())
          .thenAnswer((_) async => const Err(UnauthorizedFailure()));

      await cubit.restoreSession();

      expect(
        cubit.state,
        const AuthState.unauthenticated(sessionExpired: true),
      );
      verify(() => logout()).called(1);
    });

    test('офлайн с кэшем → остаёмся во входе', () async {
      when(() => getCachedUser())
          .thenAnswer((_) async => const Success(_cached));
      when(() => refreshCurrentUser())
          .thenAnswer((_) async => const Err(NetworkFailure()));

      await cubit.restoreSession();

      expect(cubit.state, const AuthState.authenticated(_cached));
      verifyNever(() => logout());
    });

    test('офлайн без кэша → гость', () async {
      when(() => getCachedUser()).thenAnswer((_) async => const Success(null));
      when(() => refreshCurrentUser())
          .thenAnswer((_) async => const Err(NetworkFailure()));

      await cubit.restoreSession();

      expect(cubit.state, const AuthState.unauthenticated());
    });

    test('вышли, пока ждали /auth/me → ответ игнорируется', () async {
      final response = Completer<Result<User>>();
      when(() => getCachedUser())
          .thenAnswer((_) async => const Success(_cached));
      when(() => refreshCurrentUser()).thenAnswer((_) => response.future);

      final restoring = cubit.restoreSession();
      await Future<void>.delayed(Duration.zero);
      await cubit.logout();
      response.complete(Success(_fresh));
      await restoring;

      expect(cubit.state, const AuthState.unauthenticated());
    });
  });

  test('signedIn → authenticated', () {
    cubit.signedIn(_cached);

    expect(cubit.state, const AuthState.authenticated(_cached));
  });

  test('logout → стирает сессию и unauthenticated', () async {
    cubit.signedIn(_cached);

    await cubit.logout();

    expect(cubit.state, const AuthState.unauthenticated());
    verify(() => logout()).called(1);
  });

  test('событие «сессия истекла» → выход и sessionExpired', () async {
    cubit.signedIn(_cached);

    expired.add(null);
    await cubit.stream.firstWhere((s) => s is Unauthenticated);

    expect(cubit.state, const AuthState.unauthenticated(sessionExpired: true));
    verify(() => logout()).called(1);
  });

  test('событие «сессия истекла» у гостя игнорируется', () async {
    await cubit.logout();
    clearInteractions(logout);

    expired.add(null);
    await Future<void>.delayed(Duration.zero);

    expect(cubit.state, const AuthState.unauthenticated());
    verifyNever(() => logout());
  });
}
