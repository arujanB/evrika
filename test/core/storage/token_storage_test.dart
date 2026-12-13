import 'package:evrika_shop/core/storage/token_storage.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockSecureStorage extends Mock implements FlutterSecureStorage {}

void main() {
  late _MockSecureStorage secure;
  late SecureTokenStorage storage;
  late Map<String, String> saved;

  setUp(() {
    secure = _MockSecureStorage();
    storage = SecureTokenStorage(secure);
    saved = {};
    when(() => secure.read(key: any(named: 'key')))
        .thenAnswer((inv) async => saved[inv.namedArguments[#key]]);
    when(
      () => secure.write(
        key: any(named: 'key'),
        value: any(named: 'value'),
      ),
    ).thenAnswer((inv) async {
      saved[inv.namedArguments[#key] as String] =
          inv.namedArguments[#value] as String;
    });
    when(() => secure.delete(key: any(named: 'key'))).thenAnswer((inv) async {
      saved.remove(inv.namedArguments[#key]);
    });
  });

  test('save → read возвращает ту же пару', () async {
    const AuthTokens tokens = (accessToken: 'a', refreshToken: 'r');

    await storage.save(tokens);

    expect(await storage.read(), tokens);
  });

  test('пусто → null', () async {
    expect(await storage.read(), isNull);
  });

  test('сохранена только часть пары → null', () async {
    saved['auth.accessToken'] = 'a';

    expect(await storage.read(), isNull);
  });

  test('clear удаляет оба токена', () async {
    await storage.save((accessToken: 'a', refreshToken: 'r'));

    await storage.clear();

    expect(saved, isEmpty);
    expect(await storage.read(), isNull);
  });
}
