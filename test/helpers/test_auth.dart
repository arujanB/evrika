import 'package:evrika_shop/app/app.dart';
import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/router/app_router.dart';
import 'package:evrika_shop/features/auth/domain/entities/login_identifier.dart';
import 'package:evrika_shop/features/auth/domain/entities/registration_data.dart';
import 'package:evrika_shop/features/auth/domain/entities/user.dart';
import 'package:evrika_shop/features/auth/domain/repositories/auth_repository.dart';
import 'package:evrika_shop/features/auth/domain/usecases/get_cached_user.dart';
import 'package:evrika_shop/features/auth/domain/usecases/login.dart';
import 'package:evrika_shop/features/auth/domain/usecases/logout.dart';
import 'package:evrika_shop/features/auth/domain/usecases/refresh_current_user.dart';
import 'package:evrika_shop/features/auth/domain/usecases/register.dart';
import 'package:evrika_shop/features/auth/domain/usecases/watch_session_expired.dart';
import 'package:evrika_shop/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:evrika_shop/features/auth/presentation/cubit/login_cubit.dart';
import 'package:evrika_shop/features/auth/presentation/cubit/register_cubit.dart';
import 'package:evrika_shop/features/cart/domain/entities/cart_item.dart';
import 'package:evrika_shop/features/catalog/domain/entities/category.dart';
import 'package:evrika_shop/features/notifications/domain/entities/app_notification.dart';
import 'package:evrika_shop/features/orders/domain/entities/order.dart';
import 'package:evrika_shop/features/settings/domain/entities/app_language.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import 'test_cart.dart';
import 'test_catalog.dart';
import 'test_checkout.dart';
import 'test_home.dart';
import 'test_notifications.dart';
import 'test_orders.dart';
import 'test_settings_cubit.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

const testUser = User(
  id: 1,
  username: 'emilys',
  firstName: 'Emily',
  lastName: 'Johnson',
  email: 'emily.johnson@x.dummyjson.com',
);

/// Настоящий [AuthCubit] с настоящими use cases поверх мок-репозитория.
///
/// [user] не `null` — пользователь уже вошёл. Вход и регистрация в
/// репозитории всегда успешны и возвращают [testUser]. Cubit-ы форм
/// регистрируются в get_it: их создаёт роутер.
Future<AuthCubit> buildTestAuthCubit({
  User? user,
  Stream<void> sessionExpired = const Stream.empty(),
}) async {
  registerFallbackValue(const LoginIdentifier.email(''));
  registerFallbackValue(
    const RegistrationData(
      firstName: '',
      lastName: '',
      identifier: LoginIdentifier.email(''),
      password: '',
    ),
  );

  final repository = MockAuthRepository();
  when(() => repository.sessionExpired).thenAnswer((_) => sessionExpired);
  when(() => repository.getCachedUser()).thenAnswer((_) async => Success(user));
  when(() => repository.fetchCurrentUser()).thenAnswer(
    (_) async =>
        user == null ? const Err(UnauthorizedFailure()) : Success(user),
  );
  when(() => repository.logout()).thenAnswer((_) async => const Success(null));
  when(() => repository.login(any(), any()))
      .thenAnswer((_) async => const Success(testUser));
  when(() => repository.register(any()))
      .thenAnswer((_) async => const Success(testUser));

  final getIt = GetIt.instance;
  if (getIt.isRegistered<LoginCubit>()) getIt.unregister<LoginCubit>();
  if (getIt.isRegistered<RegisterCubit>()) getIt.unregister<RegisterCubit>();
  getIt
    ..registerFactory<LoginCubit>(() => LoginCubit(Login(repository)))
    ..registerFactory<RegisterCubit>(() => RegisterCubit(Register(repository)));

  final cubit = AuthCubit(
    GetCachedUser(repository),
    RefreshCurrentUser(repository),
    Logout(repository),
    WatchSessionExpired(repository),
  );
  await cubit.restoreSession();
  return cubit;
}

/// Всё приложение с тестовыми cubit-ами (без hive, сети и DI-инициализации).
Future<Widget> buildTestApp({
  User? user,
  List<Category>? categories,
  List<CartItem> cartItems = const [],
  List<Order> orders = const [],
  AppLanguage language = AppLanguage.ru,
  Stream<void> sessionExpired = const Stream.empty(),
  List<AppNotification> notifications = const [],
}) async {
  registerTestHome();
  registerTestCatalog(categories: categories);
  registerTestCheckout();
  registerTestOrders(orders: orders);
  final auth = await buildTestAuthCubit(
    user: user,
    sessionExpired: sessionExpired,
  );
  return App(
    router: AppRouter(auth).router,
    settingsCubit: buildTestSettingsCubit(language: language),
    authCubit: auth,
    cartCubit: buildTestCartCubit(items: cartItems),
    notificationsCubit: buildTestNotificationsCubit(
      notifications: notifications,
    ),
  );
}
