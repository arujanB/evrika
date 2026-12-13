import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

/// Пара токенов DummyJSON. Record вместо класса: это просто два поля,
/// а равенство и `toString` записи уже умеют.
typedef AuthTokens = ({String accessToken, String refreshToken});

/// Хранилище токенов. Интерфейс нужен, чтобы в тестах подменять
/// его моком, не трогая настоящее защищённое хранилище.
abstract interface class TokenStorage {
  /// `null`, если пользователь не вошёл (или сохранена только часть пары).
  Future<AuthTokens?> read();

  Future<void> save(AuthTokens tokens);

  Future<void> clear();
}

/// Хранит токены в `flutter_secure_storage`
/// (Keychain на iOS, зашифрованное хранилище на Android).
@LazySingleton(as: TokenStorage)
class SecureTokenStorage implements TokenStorage {
  SecureTokenStorage(this._storage);

  final FlutterSecureStorage _storage;

  static const String _accessKey = 'auth.accessToken';
  static const String _refreshKey = 'auth.refreshToken';

  @override
  Future<AuthTokens?> read() async {
    final String? access = await _storage.read(key: _accessKey);
    final String? refresh = await _storage.read(key: _refreshKey);
    if (access == null || refresh == null) {
      return null;
    }
    return (accessToken: access, refreshToken: refresh);
  }

  @override
  Future<void> save(AuthTokens tokens) async {
    await _storage.write(key: _accessKey, value: tokens.accessToken);
    await _storage.write(key: _refreshKey, value: tokens.refreshToken);
  }

  @override
  Future<void> clear() async {
    await _storage.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
  }
}
