import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/user.dart';

part 'auth_state.freezed.dart';

/// Вошёл ли пользователь. Слушают роутер (redirect) и экраны.
@freezed
sealed class AuthState with _$AuthState {
  /// Старт приложения: ещё читаем токены и кэш (доли секунды).
  const factory AuthState.unknown() = AuthUnknown;

  const factory AuthState.authenticated(User user) = Authenticated;

  /// [sessionExpired]: вышли не сами, а потому что токен истёк
  /// и обновить его не удалось — экран входа покажет баннер.
  const factory AuthState.unauthenticated({
    @Default(false) bool sessionExpired,
  }) = Unauthenticated;
}
