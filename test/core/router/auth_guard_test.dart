import 'package:evrika_shop/core/router/app_routes.dart';
import 'package:evrika_shop/core/router/auth_guard.dart';
import 'package:flutter_test/flutter_test.dart';

String? _redirect(AuthStatus status, String location) =>
    authRedirect(status: status, uri: Uri.parse(location));

void main() {
  group('гость', () {
    test('открытые разделы доступны', () {
      for (final path in [
        AppRoutes.home,
        AppRoutes.catalog,
        AppRoutes.cart,
        AppRoutes.profile,
        AppRoutes.settings,
        AppRoutes.login,
        AppRoutes.register,
      ]) {
        expect(_redirect(AuthStatus.guest, path), isNull, reason: path);
      }
    });

    test('заказы и checkout → вход с возвратом', () {
      expect(_redirect(AuthStatus.guest, '/orders'), '/login?from=%2Forders');
      expect(
        _redirect(AuthStatus.guest, '/orders/42'),
        '/login?from=%2Forders%2F42',
      );
      expect(
        _redirect(AuthStatus.guest, '/checkout?step=2'),
        '/login?from=%2Fcheckout%3Fstep%3D2',
      );
    });

    test('уведомления → вход с возвратом', () {
      expect(
        _redirect(AuthStatus.guest, '/notifications'),
        '/login?from=%2Fnotifications',
      );
    });

    test('похожий, но другой путь не защищён', () {
      expect(_redirect(AuthStatus.guest, '/ordersfoo'), isNull);
    });
  });

  group('вошёл', () {
    test('защищённые пути доступны', () {
      expect(_redirect(AuthStatus.authenticated, '/orders'), isNull);
      expect(_redirect(AuthStatus.authenticated, '/checkout'), isNull);
    });

    test('со входа и регистрации — на from', () {
      expect(
        _redirect(AuthStatus.authenticated, '/login?from=%2Forders'),
        '/orders',
      );
      expect(
        _redirect(AuthStatus.authenticated, '/register?from=%2Fprofile'),
        '/profile',
      );
    });

    test('без from или с подозрительным from — на главную', () {
      for (final location in [
        '/login',
        '/login?from=https%3A%2F%2Fevil.com',
        '/login?from=%2F%2Fevil.com',
        '/login?from=%2Flogin',
      ]) {
        expect(
          _redirect(AuthStatus.authenticated, location),
          AppRoutes.home,
          reason: location,
        );
      }
    });
  });

  test('unknown — никуда не уводим', () {
    expect(_redirect(AuthStatus.unknown, '/orders'), isNull);
    expect(_redirect(AuthStatus.unknown, '/login'), isNull);
  });
}
