import 'app_routes.dart';

/// Состояние входа глазами роутера. Своё простое перечисление,
/// чтобы правила redirect не зависели от классов auth-фичи
/// и проверялись обычным unit-тестом.
enum AuthStatus { unknown, authenticated, guest }

/// Пути, куда гостю нельзя: заказы, оформление заказа и уведомления
/// (вместе со всеми вложенными путями, например `/orders/42`).
const List<String> protectedPaths = [
  AppRoutes.orders,
  AppRoutes.checkout,
  AppRoutes.notifications,
];

bool isProtectedPath(String path) =>
    protectedPaths.any((p) => path == p || path.startsWith('$p/'));

/// Правила redirect. `null` — остаться на запрошенном пути.
///
/// - `unknown` (ещё читаем токены): никуда не уводим, redirect
///   перезапустится, когда статус станет известен;
/// - гость на защищённом пути → `/login?from=<путь>`;
/// - вошедший на `/login` или `/register` → обратно на `from` или на главную.
String? authRedirect({required AuthStatus status, required Uri uri}) {
  final String path = uri.path;
  switch (status) {
    case AuthStatus.unknown:
      return null;
    case AuthStatus.guest:
      return isProtectedPath(path)
          ? AppRoutes.withFrom(AppRoutes.login, uri.toString())
          : null;
    case AuthStatus.authenticated:
      final bool onAuthPage =
          path == AppRoutes.login || path == AppRoutes.register;
      if (!onAuthPage) return null;
      return safeFrom(uri.queryParameters[AppRoutes.fromParam]) ??
          AppRoutes.home;
  }
}

/// `from` берём, только если это путь внутри приложения: начинается с `/`
/// (но не `//host`) и не ведёт снова на вход или регистрацию.
String? safeFrom(String? from) {
  if (from == null || !from.startsWith('/') || from.startsWith('//')) {
    return null;
  }
  final String path = Uri.parse(from).path;
  if (path == AppRoutes.login || path == AppRoutes.register) {
    return null;
  }
  return from;
}
