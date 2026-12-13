import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/main_shell.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/cubit/auth_state.dart';
import '../../features/auth/presentation/cubit/login_cubit.dart';
import '../../features/auth/presentation/cubit/register_cubit.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/catalog/presentation/cubit/categories_cubit.dart';
import '../../features/catalog/presentation/cubit/category_products_cubit.dart';
import '../../features/catalog/presentation/pages/catalog_page.dart';
import '../../features/catalog/presentation/pages/category_products_page.dart';
import '../../features/checkout/presentation/cubit/card_payment_cubit.dart';
import '../../features/checkout/presentation/cubit/checkout_cubit.dart';
import '../../features/checkout/presentation/cubit/qr_payment_cubit.dart';
import '../../features/checkout/presentation/pages/card_payment_page.dart';
import '../../features/checkout/presentation/pages/checkout_page.dart';
import '../../features/checkout/presentation/pages/order_success_page.dart';
import '../../features/checkout/presentation/pages/qr_payment_page.dart';
import '../../features/home/presentation/cubit/home_cubit.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/notifications/presentation/pages/notifications_page.dart';
import '../../features/orders/presentation/cubit/order_details_cubit.dart';
import '../../features/orders/presentation/cubit/orders_cubit.dart';
import '../../features/orders/presentation/pages/order_details_page.dart';
import '../../features/orders/presentation/pages/orders_page.dart';
import '../../features/product/presentation/cubit/product_details_cubit.dart';
import '../../features/product/presentation/pages/product_details_page.dart';
import '../../features/settings/presentation/pages/profile_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../di/injection.dart';
import 'app_routes.dart';
import 'auth_guard.dart';
import 'stream_listenable.dart';

/// Навигация приложения.
///
/// Нижние вкладки сделаны через [StatefulShellRoute.indexedStack]: у каждой
/// вкладки (branch) свой стек экранов, и при переключении он сохраняется.
///
/// Вход и регистрация — маршруты верхнего уровня (на весь экран).
/// Доступ к защищённым путям проверяет [authRedirect]; при каждой смене
/// [AuthCubit] роутер перезапускает redirect (`refreshListenable`).
@singleton
class AppRouter {
  AppRouter(this._auth) {
    _auth.stream.listen(_onAuthChanged);
  }

  final AuthCubit _auth;

  late final GoRouter router = GoRouter(
    initialLocation: AppRoutes.home,
    refreshListenable: StreamListenable(_auth.stream),
    redirect: _redirect,
    routes: [
      GoRoute(
        path: AppRoutes.login,
        // Свой cubit формы на каждое открытие; закроется вместе с экраном.
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<LoginCubit>(),
          child: LoginPage(from: _from(state)),
        ),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<RegisterCubit>(),
          child: RegisterPage(from: _from(state)),
        ),
      ),
      // Карточка товара — на весь экран, поверх вкладок: её откроют
      // и каталог, главная, уведомления.
      GoRoute(
        path: '${AppRoutes.product}/:${AppRoutes.productIdParam}',
        builder: (context, state) {
          // Не число — такого товара нет: репозиторий вернёт 404.
          final int id =
              int.tryParse(
                state.pathParameters[AppRoutes.productIdParam] ?? '',
              ) ??
              0;
          return BlocProvider(
            create: (_) => getIt<ProductDetailsCubit>()..load(id),
            child: const ProductDetailsPage(),
          );
        },
      ),
      // Уведомления — на весь экран. Cubit общий (из App), гостя
      // redirect уводит на вход.
      GoRoute(
        path: AppRoutes.notifications,
        builder: (context, state) => const NotificationsPage(),
      ),
      // Оформление заказа — на весь экран. Гостя redirect уводит на вход.
      GoRoute(
        path: AppRoutes.checkout,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<CheckoutCubit>()..load(),
          child: const CheckoutPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.checkoutCardPath,
        builder: (context, state) {
          final String id = _orderId(state);
          return BlocProvider(
            create: (_) => getIt<CardPaymentCubit>()..load(id),
            child: CardPaymentPage(orderId: id, repay: _repay(state)),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.checkoutQrPath,
        builder: (context, state) {
          final String id = _orderId(state);
          return BlocProvider(
            create: (_) => getIt<QrPaymentCubit>()..start(id),
            child: QrPaymentPage(orderId: id, repay: _repay(state)),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.checkoutSuccessPath,
        builder: (context, state) => OrderSuccessPage(orderId: _orderId(state)),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          _branch(
            AppRoutes.home,
            // Cubit живёт вместе с вкладкой: при возврате данные уже на экране.
            BlocProvider(
              create: (_) => getIt<HomeCubit>()..load(),
              child: const HomePage(),
            ),
          ),
          _branch(
            AppRoutes.catalog,
            // Cubit создаётся при первом открытии вкладки и живёт, пока
            // жива вкладка: при возврате категории уже на экране.
            BlocProvider(
              create: (_) => getIt<CategoriesCubit>()..load(),
              child: const CatalogPage(),
            ),
            routes: [
              GoRoute(
                path: ':${AppRoutes.categoryIdParam}',
                builder: (context, state) {
                  final String id =
                      state.pathParameters[AppRoutes.categoryIdParam] ?? '';
                  return BlocProvider(
                    create: (_) => getIt<CategoryProductsCubit>()..load(id),
                    child: CategoryProductsPage(categoryId: id),
                  );
                },
              ),
            ],
          ),
          _branch(AppRoutes.cart, const CartPage()),
          _branch(
            AppRoutes.orders,
            // Cubit живёт вместе с вкладкой. Вкладка защищена (вход нужен),
            // поэтому пользователь уже известен; смену пользователя
            // страница отслеживает сама.
            BlocProvider(
              create: (_) {
                final cubit = getIt<OrdersCubit>();
                if (_auth.state case Authenticated(:final user)) {
                  cubit.load(user.id);
                }
                return cubit;
              },
              child: const OrdersPage(),
            ),
            routes: [
              GoRoute(
                path: ':${AppRoutes.orderIdParam}',
                builder: (context, state) {
                  final String id = _orderId(state);
                  return BlocProvider(
                    create: (_) => getIt<OrderDetailsCubit>()..load(id),
                    child: OrderDetailsPage(orderId: id),
                  );
                },
              ),
            ],
          ),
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

  static String _orderId(GoRouterState state) =>
      state.pathParameters[AppRoutes.orderIdParam] ?? '';

  static bool _repay(GoRouterState state) =>
      state.uri.queryParameters[AppRoutes.repayParam] == '1';

  static String? _from(GoRouterState state) =>
      safeFrom(state.uri.queryParameters[AppRoutes.fromParam]);

  String? _redirect(BuildContext context, GoRouterState state) =>
      authRedirect(status: _status(_auth.state), uri: state.uri);

  static AuthStatus _status(AuthState state) => switch (state) {
    AuthUnknown() => AuthStatus.unknown,
    Authenticated() => AuthStatus.authenticated,
    Unauthenticated() => AuthStatus.guest,
  };

  /// Сессия истекла (`AuthSessionEvents.expired`) — отправляем на вход
  /// с любого экрана, а после входа вернём туда же.
  void _onAuthChanged(AuthState state) {
    if (state case Unauthenticated(sessionExpired: true)) {
      final Uri current = router.routerDelegate.currentConfiguration.uri;
      if (current.path == AppRoutes.login) return;
      router.go(AppRoutes.withFrom(AppRoutes.login, current.toString()));
    }
  }
}
