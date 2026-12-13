import 'dart:async';

import 'package:injectable/injectable.dart';

/// Сообщает, что сессия закончилась: токен истёк и обновить его не удалось.
///
/// Пишет сюда `AuthInterceptor`, а слушать будет auth-фича
/// (сбросить состояние и через redirect go_router отправить на вход).
@lazySingleton
class AuthSessionEvents {
  final StreamController<void> _expired = StreamController<void>.broadcast();

  Stream<void> get expired => _expired.stream;

  void notifyExpired() => _expired.add(null);

  @disposeMethod
  Future<void> dispose() => _expired.close();
}
