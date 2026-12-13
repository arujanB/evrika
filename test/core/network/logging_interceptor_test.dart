import 'package:evrika_shop/core/network/interceptors/logging_interceptor.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LoggingInterceptor.maskSecrets', () {
    test('скрывает пароль и токены, остальное оставляет', () {
      final Object? masked = LoggingInterceptor.maskSecrets({
        'username': 'emilys',
        'password': 'emilyspass',
        'accessToken': 'aaa',
        'refreshToken': 'bbb',
      });

      expect(masked, {
        'username': 'emilys',
        'password': '***',
        'accessToken': '***',
        'refreshToken': '***',
      });
    });

    test('проходит по вложенным Map и List', () {
      final Object? masked = LoggingInterceptor.maskSecrets({
        'users': [
          {'id': 1, 'password': 'x'},
        ],
      });

      expect(masked, {
        'users': [
          {'id': 1, 'password': '***'},
        ],
      });
    });

    test('не-JSON данные возвращает как есть', () {
      expect(LoggingInterceptor.maskSecrets('plain'), 'plain');
      expect(LoggingInterceptor.maskSecrets(null), isNull);
    });
  });
}
