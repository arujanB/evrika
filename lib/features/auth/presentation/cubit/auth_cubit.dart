import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/get_cached_user.dart';
import '../../domain/usecases/logout.dart';
import '../../domain/usecases/refresh_current_user.dart';
import '../../domain/usecases/watch_session_expired.dart';
import 'auth_state.dart';

/// Сессия пользователя на всё приложение. Живёт над MaterialApp,
/// поэтому `@singleton`: тот же экземпляр получает и роутер.
@singleton
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(
    this._getCachedUser,
    this._refreshCurrentUser,
    this._logout,
    WatchSessionExpired watchSessionExpired,
  ) : super(const AuthState.unknown()) {
    _expiredSubscription = watchSessionExpired().listen(
      (_) => _onSessionExpired(),
    );
  }

  final GetCachedUser _getCachedUser;
  final RefreshCurrentUser _refreshCurrentUser;
  final Logout _logout;
  late final StreamSubscription<void> _expiredSubscription;

  /// Автовход при запуске (stale-while-revalidate):
  /// 1. профиль из кэша — сразу «вошли», даже без сети;
  /// 2. `/auth/me` — проверяем сессию и обновляем профиль.
  Future<void> restoreSession() async {
    if (await _getCachedUser() case Success(value: final User user)) {
      emit(AuthState.authenticated(user));
    }

    final Result<User> fresh = await _refreshCurrentUser();
    // Пока ждали сеть, пользователь мог выйти — тогда ответ уже не нужен.
    if (isClosed || state is Unauthenticated) return;

    switch (fresh) {
      case Success(:final value):
        emit(AuthState.authenticated(value));
      case Err(failure: UnauthorizedFailure()):
        // Гость (токенов нет) или сессия истекла.
        final bool wasSignedIn = state is Authenticated;
        await _logout();
        emit(AuthState.unauthenticated(sessionExpired: wasSignedIn));
      case Err():
        // Нет сети или сервер недоступен. Если был кэш — остаёмся во входе,
        // офлайн-режим. Иначе считаем гостем до следующего запуска.
        if (state is! Authenticated) {
          emit(const AuthState.unauthenticated());
        }
    }
  }

  /// Вход или регистрация прошли успешно (вызывают экраны входа).
  void signedIn(User user) => emit(AuthState.authenticated(user));

  Future<void> logout() async {
    await _logout();
    emit(const AuthState.unauthenticated());
  }

  /// `AuthInterceptor` не смог обновить токен.
  Future<void> _onSessionExpired() async {
    if (state is Unauthenticated) return;
    await _logout();
    if (isClosed) return;
    emit(const AuthState.unauthenticated(sessionExpired: true));
  }

  @override
  Future<void> close() async {
    await _expiredSubscription.cancel();
    return super.close();
  }
}
