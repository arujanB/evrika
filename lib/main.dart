import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'core/di/injection.dart';
import 'core/router/app_router.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/cart/presentation/cubit/cart_cubit.dart';
import 'features/notifications/presentation/cubit/notifications_cubit.dart';
import 'features/settings/presentation/cubit/settings_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(
    App(
      router: getIt<AppRouter>().router,
      // Читаем настройки до первого кадра: сразу нужная тема и язык.
      settingsCubit: getIt<SettingsCubit>()..load(),
      // Автовход: профиль из кэша сразу, затем проверка через /auth/me.
      // Не ждём: приложение открывается, пока идёт запрос.
      authCubit: getIt<AuthCubit>()..restoreSession(),
      // Корзина из hive, синхронно: бейдж на вкладке сразу верный.
      cartCubit: getIt<CartCubit>()..load(),
      // Уведомления загрузит NotificationsSync, когда станет известно, кто вошёл.
      notificationsCubit: getIt<NotificationsCubit>(),
    ),
  );
}
