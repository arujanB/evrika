/// Тестовый пользователь DummyJSON (id 1).
///
/// Нужен для имитации регистрации: `/users/add` не сохраняет пользователя,
/// поэтому после него входим под этим аккаунтом (см. README, «Авторизация»).
/// Email и пароль показываем подсказкой на экране входа.
abstract final class DemoAccount {
  static const String username = 'emilys';
  static const String email = 'emily.johnson@x.dummyjson.com';
  static const String password = 'emilyspass';
}
