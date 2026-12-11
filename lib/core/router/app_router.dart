import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/main_shell.dart';
import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/catalog/presentation/pages/catalog_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/orders/presentation/pages/orders_page.dart';
import '../../features/settings/presentation/pages/profile_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import 'app_routes.dart';

/// Навигация приложения.
///
/// Нижние вкладки сделаны через [StatefulShellRoute.indexedStack]: у каждой
/// вкладки (branch) свой стек экранов, и при переключении он сохраняется.
@singleton
class AppRouter {
  AppRouter();

  late final GoRouter router = GoRouter(
    initialLocation: AppRoutes.home,
    redirect: _redirect,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          _branch(AppRoutes.home, const HomePage()),
          _branch(AppRoutes.catalog, const CatalogPage()),
          _branch(AppRoutes.cart, const CartPage()),
          _branch(AppRoutes.orders, const OrdersPage()),
          _branch(
            AppRoutes.profile,
            const ProfilePage(),
            routes: [
              GoRoute(
                path: AppRoutes.settingsSegment,
                builder: (context, state) => const SettingsPage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );

  StatefulShellBranch _branch(
    String path,
    Widget page, {
    List<RouteBase> routes = const [],
  }) {
    return StatefulShellBranch(
      routes: [
        GoRoute(path: path, builder: (context, state) => page, routes: routes),
      ],
    );
  }

  /// Место для проверки авторизации.
  ///
  /// Позже здесь будем смотреть состояние AuthCubit: неавторизованного
  /// пользователя отправлять на экран входа (вернуть его путь), а при смене
  /// состояния перезапускать redirect через `refreshListenable`.
  /// `null` означает «остаться на запрошенном пути».
  String? _redirect(BuildContext context, GoRouterState state) => null;
}
