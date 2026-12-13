// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:dio/dio.dart' as _i361;
import 'package:evrika_shop/core/network/auth_session_events.dart' as _i706;
import 'package:evrika_shop/core/network/content/content_remote_data_source.dart'
    as _i81;
import 'package:evrika_shop/core/network/interceptors/auth_interceptor.dart'
    as _i286;
import 'package:evrika_shop/core/network/internet_probe.dart' as _i56;
import 'package:evrika_shop/core/network/network_info.dart' as _i763;
import 'package:evrika_shop/core/network/network_module.dart' as _i649;
import 'package:evrika_shop/core/network/watch_network_status.dart' as _i821;
import 'package:evrika_shop/core/router/app_router.dart' as _i267;
import 'package:evrika_shop/core/storage/storage_module.dart' as _i94;
import 'package:evrika_shop/core/storage/token_storage.dart' as _i165;
import 'package:evrika_shop/core/utils/clock.dart' as _i512;
import 'package:evrika_shop/features/auth/data/datasources/auth_local_data_source.dart'
    as _i761;
import 'package:evrika_shop/features/auth/data/datasources/auth_remote_data_source.dart'
    as _i58;
import 'package:evrika_shop/features/auth/data/repositories/auth_repository_impl.dart'
    as _i397;
import 'package:evrika_shop/features/auth/domain/repositories/auth_repository.dart'
    as _i335;
import 'package:evrika_shop/features/auth/domain/usecases/get_cached_user.dart'
    as _i389;
import 'package:evrika_shop/features/auth/domain/usecases/login.dart' as _i797;
import 'package:evrika_shop/features/auth/domain/usecases/logout.dart' as _i925;
import 'package:evrika_shop/features/auth/domain/usecases/refresh_current_user.dart'
    as _i85;
import 'package:evrika_shop/features/auth/domain/usecases/register.dart'
    as _i814;
import 'package:evrika_shop/features/auth/domain/usecases/watch_session_expired.dart'
    as _i62;
import 'package:evrika_shop/features/auth/presentation/cubit/auth_cubit.dart'
    as _i582;
import 'package:evrika_shop/features/auth/presentation/cubit/login_cubit.dart'
    as _i710;
import 'package:evrika_shop/features/auth/presentation/cubit/register_cubit.dart'
    as _i59;
import 'package:evrika_shop/features/cart/data/datasources/cart_local_data_source.dart'
    as _i951;
import 'package:evrika_shop/features/cart/data/repositories/cart_repository_impl.dart'
    as _i287;
import 'package:evrika_shop/features/cart/domain/repositories/cart_repository.dart'
    as _i184;
import 'package:evrika_shop/features/cart/domain/usecases/add_to_cart.dart'
    as _i540;
import 'package:evrika_shop/features/cart/domain/usecases/change_cart_quantity.dart'
    as _i250;
import 'package:evrika_shop/features/cart/domain/usecases/clear_cart.dart'
    as _i155;
import 'package:evrika_shop/features/cart/domain/usecases/get_cart.dart'
    as _i276;
import 'package:evrika_shop/features/cart/domain/usecases/remove_from_cart.dart'
    as _i640;
import 'package:evrika_shop/features/cart/presentation/cubit/cart_cubit.dart'
    as _i151;
import 'package:evrika_shop/features/catalog/data/datasources/catalog_local_data_source.dart'
    as _i876;
import 'package:evrika_shop/features/catalog/data/repositories/category_repository_impl.dart'
    as _i1057;
import 'package:evrika_shop/features/catalog/domain/repositories/category_repository.dart'
    as _i980;
import 'package:evrika_shop/features/catalog/domain/usecases/fetch_categories.dart'
    as _i875;
import 'package:evrika_shop/features/catalog/domain/usecases/get_cached_categories.dart'
    as _i269;
import 'package:evrika_shop/features/catalog/domain/usecases/get_category.dart'
    as _i1000;
import 'package:evrika_shop/features/catalog/presentation/cubit/categories_cubit.dart'
    as _i197;
import 'package:evrika_shop/features/catalog/presentation/cubit/category_products_cubit.dart'
    as _i353;
import 'package:evrika_shop/features/checkout/data/datasources/fake_acquirer_data_source.dart'
    as _i529;
import 'package:evrika_shop/features/checkout/data/repositories/checkout_repository_impl.dart'
    as _i806;
import 'package:evrika_shop/features/checkout/data/repositories/payment_repository_impl.dart'
    as _i753;
import 'package:evrika_shop/features/checkout/domain/repositories/checkout_repository.dart'
    as _i101;
import 'package:evrika_shop/features/checkout/domain/repositories/payment_repository.dart'
    as _i894;
import 'package:evrika_shop/features/checkout/domain/usecases/expire_qr_payment.dart'
    as _i12;
import 'package:evrika_shop/features/checkout/domain/usecases/get_checkout_config.dart'
    as _i24;
import 'package:evrika_shop/features/checkout/domain/usecases/get_checkout_options.dart'
    as _i1047;
import 'package:evrika_shop/features/checkout/domain/usecases/pay_by_card.dart'
    as _i976;
import 'package:evrika_shop/features/checkout/domain/usecases/place_order.dart'
    as _i171;
import 'package:evrika_shop/features/checkout/domain/usecases/restart_qr_payment.dart'
    as _i154;
import 'package:evrika_shop/features/checkout/domain/usecases/simulate_qr_bank_payment.dart'
    as _i132;
import 'package:evrika_shop/features/checkout/presentation/cubit/card_payment_cubit.dart'
    as _i940;
import 'package:evrika_shop/features/checkout/presentation/cubit/checkout_cubit.dart'
    as _i273;
import 'package:evrika_shop/features/checkout/presentation/cubit/qr_payment_cubit.dart'
    as _i574;
import 'package:evrika_shop/features/home/data/datasources/home_local_data_source.dart'
    as _i956;
import 'package:evrika_shop/features/home/data/repositories/home_repository_impl.dart'
    as _i812;
import 'package:evrika_shop/features/home/domain/repositories/home_repository.dart'
    as _i401;
import 'package:evrika_shop/features/home/domain/usecases/fetch_banners.dart'
    as _i879;
import 'package:evrika_shop/features/home/domain/usecases/fetch_popular_products.dart'
    as _i881;
import 'package:evrika_shop/features/home/domain/usecases/get_cached_banners.dart'
    as _i733;
import 'package:evrika_shop/features/home/domain/usecases/get_cached_popular_products.dart'
    as _i465;
import 'package:evrika_shop/features/home/presentation/cubit/home_cubit.dart'
    as _i531;
import 'package:evrika_shop/features/notifications/data/notifications_changes.dart'
    as _i226;
import 'package:evrika_shop/features/notifications/data/repositories/notification_repository_impl.dart'
    as _i734;
import 'package:evrika_shop/features/notifications/domain/repositories/notification_repository.dart'
    as _i780;
import 'package:evrika_shop/features/notifications/domain/usecases/create_notification.dart'
    as _i482;
import 'package:evrika_shop/features/notifications/domain/usecases/fetch_notifications.dart'
    as _i146;
import 'package:evrika_shop/features/notifications/domain/usecases/mark_notification_read.dart'
    as _i944;
import 'package:evrika_shop/features/notifications/domain/usecases/notify_order_created.dart'
    as _i783;
import 'package:evrika_shop/features/notifications/domain/usecases/notify_payment_succeeded.dart'
    as _i326;
import 'package:evrika_shop/features/notifications/domain/usecases/watch_notifications_changes.dart'
    as _i232;
import 'package:evrika_shop/features/notifications/presentation/cubit/notifications_cubit.dart'
    as _i549;
import 'package:evrika_shop/features/orders/data/datasources/orders_local_data_source.dart'
    as _i193;
import 'package:evrika_shop/features/orders/data/datasources/orders_remote_data_source.dart'
    as _i671;
import 'package:evrika_shop/features/orders/data/logistics/logistics_simulator.dart'
    as _i935;
import 'package:evrika_shop/features/orders/data/orders_changes.dart' as _i48;
import 'package:evrika_shop/features/orders/data/repositories/order_repository_impl.dart'
    as _i618;
import 'package:evrika_shop/features/orders/domain/repositories/order_repository.dart'
    as _i798;
import 'package:evrika_shop/features/orders/domain/usecases/fetch_order.dart'
    as _i617;
import 'package:evrika_shop/features/orders/domain/usecases/fetch_orders.dart'
    as _i18;
import 'package:evrika_shop/features/orders/domain/usecases/get_cached_order.dart'
    as _i541;
import 'package:evrika_shop/features/orders/domain/usecases/get_cached_orders.dart'
    as _i1033;
import 'package:evrika_shop/features/orders/domain/usecases/get_order.dart'
    as _i784;
import 'package:evrika_shop/features/orders/domain/usecases/watch_orders_changes.dart'
    as _i804;
import 'package:evrika_shop/features/orders/presentation/cubit/order_details_cubit.dart'
    as _i137;
import 'package:evrika_shop/features/orders/presentation/cubit/orders_cubit.dart'
    as _i160;
import 'package:evrika_shop/features/product/data/datasources/dummy_json_products_data_source.dart'
    as _i523;
import 'package:evrika_shop/features/product/data/datasources/products_local_data_source.dart'
    as _i994;
import 'package:evrika_shop/features/product/data/repositories/product_repository_impl.dart'
    as _i813;
import 'package:evrika_shop/features/product/domain/repositories/product_repository.dart'
    as _i366;
import 'package:evrika_shop/features/product/domain/usecases/fetch_product.dart'
    as _i330;
import 'package:evrika_shop/features/product/domain/usecases/fetch_products_page.dart'
    as _i995;
import 'package:evrika_shop/features/product/domain/usecases/get_cached_product.dart'
    as _i431;
import 'package:evrika_shop/features/product/domain/usecases/get_cached_products.dart'
    as _i341;
import 'package:evrika_shop/features/product/presentation/cubit/product_details_cubit.dart'
    as _i509;
import 'package:evrika_shop/features/settings/data/datasources/settings_local_data_source.dart'
    as _i231;
import 'package:evrika_shop/features/settings/data/repositories/settings_repository_impl.dart'
    as _i508;
import 'package:evrika_shop/features/settings/domain/repositories/settings_repository.dart'
    as _i548;
import 'package:evrika_shop/features/settings/domain/usecases/get_settings.dart'
    as _i407;
import 'package:evrika_shop/features/settings/domain/usecases/save_language.dart'
    as _i238;
import 'package:evrika_shop/features/settings/domain/usecases/save_theme_mode.dart'
    as _i728;
import 'package:evrika_shop/features/settings/presentation/cubit/settings_cubit.dart'
    as _i1028;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:hive_ce/hive_ce.dart' as _i1055;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final networkModule = _$NetworkModule();
    final storageModule = _$StorageModule();
    gh.lazySingleton<_i706.AuthSessionEvents>(
      () => _i706.AuthSessionEvents(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i895.Connectivity>(() => networkModule.connectivity);
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => storageModule.secureStorage,
    );
    gh.lazySingleton<_i512.Clock>(() => const _i512.Clock());
    gh.lazySingleton<_i226.NotificationsChanges>(
      () => _i226.NotificationsChanges(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i935.LogisticsSimulator>(
      () => const _i935.LogisticsSimulator(),
    );
    gh.lazySingleton<_i48.OrdersChanges>(
      () => _i48.OrdersChanges(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.dummyJsonRefreshDio,
      instanceName: 'dummyJsonRefresh',
    );
    await gh.factoryAsync<_i1055.Box<String>>(
      () => storageModule.catalogBox,
      instanceName: 'catalog',
      preResolve: true,
    );
    await gh.factoryAsync<_i1055.Box<String>>(
      () => storageModule.productsBox,
      instanceName: 'products',
      preResolve: true,
    );
    gh.lazySingleton<_i56.InternetProbe>(
      () => _i56.HttpInternetProbe(
        gh<_i361.Dio>(instanceName: 'dummyJsonRefresh'),
      ),
    );
    gh.lazySingleton<_i165.TokenStorage>(
      () => _i165.SecureTokenStorage(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.mockApiDio,
      instanceName: 'mockApi',
    );
    await gh.factoryAsync<_i1055.Box<String>>(
      () => storageModule.homeBox,
      instanceName: 'home',
      preResolve: true,
    );
    await gh.factoryAsync<_i1055.Box<String>>(
      () => storageModule.settingsBox,
      instanceName: 'settings',
      preResolve: true,
    );
    gh.lazySingleton<_i81.ContentRemoteDataSource>(
      () =>
          _i81.ContentRemoteDataSource(gh<_i361.Dio>(instanceName: 'mockApi')),
    );
    gh.lazySingleton<_i671.OrdersRemoteDataSource>(
      () =>
          _i671.OrdersRemoteDataSource(gh<_i361.Dio>(instanceName: 'mockApi')),
    );
    await gh.factoryAsync<_i1055.Box<String>>(
      () => storageModule.cartBox,
      instanceName: 'cart',
      preResolve: true,
    );
    await gh.factoryAsync<_i1055.Box<String>>(
      () => storageModule.ordersBox,
      instanceName: 'orders',
      preResolve: true,
    );
    await gh.factoryAsync<_i1055.Box<String>>(
      () => storageModule.authBox,
      instanceName: 'auth',
      preResolve: true,
    );
    gh.lazySingleton<_i763.NetworkInfo>(
      () => _i763.ConnectivityNetworkInfo(
        gh<_i895.Connectivity>(),
        gh<_i56.InternetProbe>(),
      ),
    );
    gh.lazySingleton<_i994.ProductsLocalDataSource>(
      () => _i994.ProductsLocalDataSource(
        gh<_i1055.Box<String>>(instanceName: 'products'),
      ),
    );
    gh.lazySingleton<_i951.CartLocalDataSource>(
      () => _i951.CartLocalDataSource(
        gh<_i1055.Box<String>>(instanceName: 'cart'),
      ),
    );
    gh.lazySingleton<_i956.HomeLocalDataSource>(
      () => _i956.HomeLocalDataSource(
        gh<_i1055.Box<String>>(instanceName: 'home'),
      ),
    );
    gh.lazySingleton<_i286.AuthInterceptor>(
      () => _i286.AuthInterceptor(
        gh<_i165.TokenStorage>(),
        gh<_i361.Dio>(instanceName: 'dummyJsonRefresh'),
        gh<_i706.AuthSessionEvents>(),
      ),
    );
    gh.lazySingleton<_i101.CheckoutRepository>(
      () => _i806.CheckoutRepositoryImpl(gh<_i81.ContentRemoteDataSource>()),
    );
    gh.factory<_i821.WatchNetworkStatus>(
      () => _i821.WatchNetworkStatus(gh<_i763.NetworkInfo>()),
    );
    gh.lazySingleton<_i876.CatalogLocalDataSource>(
      () => _i876.CatalogLocalDataSource(
        gh<_i1055.Box<String>>(instanceName: 'catalog'),
      ),
    );
    gh.lazySingleton<_i529.FakeAcquirerDataSource>(
      () => _i529.FakeAcquirerDataSource(gh<_i671.OrdersRemoteDataSource>()),
    );
    gh.lazySingleton<_i980.CategoryRepository>(
      () => _i1057.CategoryRepositoryImpl(
        gh<_i81.ContentRemoteDataSource>(),
        gh<_i876.CatalogLocalDataSource>(),
        gh<_i512.Clock>(),
      ),
    );
    gh.lazySingleton<_i780.NotificationRepository>(
      () => _i734.NotificationRepositoryImpl(
        gh<_i81.ContentRemoteDataSource>(),
        gh<_i226.NotificationsChanges>(),
        gh<_i512.Clock>(),
      ),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.dummyJsonDio(gh<_i286.AuthInterceptor>()),
      instanceName: 'dummyJson',
    );
    gh.factory<_i875.FetchCategories>(
      () => _i875.FetchCategories(gh<_i980.CategoryRepository>()),
    );
    gh.factory<_i269.GetCachedCategories>(
      () => _i269.GetCachedCategories(gh<_i980.CategoryRepository>()),
    );
    gh.factory<_i1000.GetCategory>(
      () => _i1000.GetCategory(gh<_i980.CategoryRepository>()),
    );
    gh.lazySingleton<_i58.AuthRemoteDataSource>(
      () => _i58.AuthRemoteDataSource(gh<_i361.Dio>(instanceName: 'dummyJson')),
    );
    gh.lazySingleton<_i523.DummyJsonProductsDataSource>(
      () => _i523.DummyJsonProductsDataSource(
        gh<_i361.Dio>(instanceName: 'dummyJson'),
      ),
    );
    gh.lazySingleton<_i401.HomeRepository>(
      () => _i812.HomeRepositoryImpl(
        gh<_i81.ContentRemoteDataSource>(),
        gh<_i523.DummyJsonProductsDataSource>(),
        gh<_i956.HomeLocalDataSource>(),
        gh<_i512.Clock>(),
      ),
    );
    gh.lazySingleton<_i184.CartRepository>(
      () => _i287.CartRepositoryImpl(gh<_i951.CartLocalDataSource>()),
    );
    gh.factory<_i24.GetCheckoutConfig>(
      () => _i24.GetCheckoutConfig(gh<_i101.CheckoutRepository>()),
    );
    gh.factory<_i1047.GetCheckoutOptions>(
      () => _i1047.GetCheckoutOptions(gh<_i101.CheckoutRepository>()),
    );
    gh.lazySingleton<_i231.SettingsLocalDataSource>(
      () => _i231.SettingsLocalDataSource(
        gh<_i1055.Box<String>>(instanceName: 'settings'),
      ),
    );
    gh.lazySingleton<_i193.OrdersLocalDataSource>(
      () => _i193.OrdersLocalDataSource(
        gh<_i1055.Box<String>>(instanceName: 'orders'),
      ),
    );
    gh.factory<_i540.AddToCart>(
      () => _i540.AddToCart(gh<_i184.CartRepository>()),
    );
    gh.factory<_i250.ChangeCartQuantity>(
      () => _i250.ChangeCartQuantity(gh<_i184.CartRepository>()),
    );
    gh.factory<_i155.ClearCart>(
      () => _i155.ClearCart(gh<_i184.CartRepository>()),
    );
    gh.factory<_i276.GetCart>(() => _i276.GetCart(gh<_i184.CartRepository>()));
    gh.factory<_i640.RemoveFromCart>(
      () => _i640.RemoveFromCart(gh<_i184.CartRepository>()),
    );
    gh.lazySingleton<_i761.AuthLocalDataSource>(
      () => _i761.AuthLocalDataSource(
        gh<_i1055.Box<String>>(instanceName: 'auth'),
      ),
    );
    gh.lazySingleton<_i548.SettingsRepository>(
      () => _i508.SettingsRepositoryImpl(gh<_i231.SettingsLocalDataSource>()),
    );
    gh.lazySingleton<_i366.ProductRepository>(
      () => _i813.ProductRepositoryImpl(
        gh<_i523.DummyJsonProductsDataSource>(),
        gh<_i81.ContentRemoteDataSource>(),
        gh<_i994.ProductsLocalDataSource>(),
        gh<_i512.Clock>(),
      ),
    );
    gh.lazySingleton<_i798.OrderRepository>(
      () => _i618.OrderRepositoryImpl(
        gh<_i671.OrdersRemoteDataSource>(),
        gh<_i193.OrdersLocalDataSource>(),
        gh<_i935.LogisticsSimulator>(),
        gh<_i48.OrdersChanges>(),
        gh<_i512.Clock>(),
      ),
    );
    gh.factory<_i879.FetchBanners>(
      () => _i879.FetchBanners(gh<_i401.HomeRepository>()),
    );
    gh.factory<_i881.FetchPopularProducts>(
      () => _i881.FetchPopularProducts(gh<_i401.HomeRepository>()),
    );
    gh.factory<_i733.GetCachedBanners>(
      () => _i733.GetCachedBanners(gh<_i401.HomeRepository>()),
    );
    gh.factory<_i465.GetCachedPopularProducts>(
      () => _i465.GetCachedPopularProducts(gh<_i401.HomeRepository>()),
    );
    gh.factory<_i531.HomeCubit>(
      () => _i531.HomeCubit(
        gh<_i733.GetCachedBanners>(),
        gh<_i879.FetchBanners>(),
        gh<_i465.GetCachedPopularProducts>(),
        gh<_i881.FetchPopularProducts>(),
        gh<_i821.WatchNetworkStatus>(),
      ),
    );
    gh.factory<_i330.FetchProduct>(
      () => _i330.FetchProduct(gh<_i366.ProductRepository>()),
    );
    gh.factory<_i995.FetchProductsPage>(
      () => _i995.FetchProductsPage(gh<_i366.ProductRepository>()),
    );
    gh.factory<_i431.GetCachedProduct>(
      () => _i431.GetCachedProduct(gh<_i366.ProductRepository>()),
    );
    gh.factory<_i341.GetCachedProducts>(
      () => _i341.GetCachedProducts(gh<_i366.ProductRepository>()),
    );
    gh.factory<_i482.CreateNotification>(
      () => _i482.CreateNotification(gh<_i780.NotificationRepository>()),
    );
    gh.factory<_i146.FetchNotifications>(
      () => _i146.FetchNotifications(gh<_i780.NotificationRepository>()),
    );
    gh.factory<_i944.MarkNotificationRead>(
      () => _i944.MarkNotificationRead(gh<_i780.NotificationRepository>()),
    );
    gh.factory<_i783.NotifyOrderCreated>(
      () => _i783.NotifyOrderCreated(gh<_i780.NotificationRepository>()),
    );
    gh.factory<_i326.NotifyPaymentSucceeded>(
      () => _i326.NotifyPaymentSucceeded(gh<_i780.NotificationRepository>()),
    );
    gh.factory<_i232.WatchNotificationsChanges>(
      () => _i232.WatchNotificationsChanges(gh<_i780.NotificationRepository>()),
    );
    gh.lazySingleton<_i894.PaymentRepository>(
      () => _i753.PaymentRepositoryImpl(
        gh<_i529.FakeAcquirerDataSource>(),
        gh<_i48.OrdersChanges>(),
      ),
    );
    gh.lazySingleton<_i335.AuthRepository>(
      () => _i397.AuthRepositoryImpl(
        gh<_i58.AuthRemoteDataSource>(),
        gh<_i761.AuthLocalDataSource>(),
        gh<_i165.TokenStorage>(),
        gh<_i706.AuthSessionEvents>(),
      ),
    );
    gh.factory<_i197.CategoriesCubit>(
      () => _i197.CategoriesCubit(
        gh<_i269.GetCachedCategories>(),
        gh<_i875.FetchCategories>(),
        gh<_i821.WatchNetworkStatus>(),
      ),
    );
    gh.factory<_i407.GetSettings>(
      () => _i407.GetSettings(gh<_i548.SettingsRepository>()),
    );
    gh.factory<_i238.SaveLanguage>(
      () => _i238.SaveLanguage(gh<_i548.SettingsRepository>()),
    );
    gh.factory<_i728.SaveThemeMode>(
      () => _i728.SaveThemeMode(gh<_i548.SettingsRepository>()),
    );
    gh.factory<_i549.NotificationsCubit>(
      () => _i549.NotificationsCubit(
        gh<_i146.FetchNotifications>(),
        gh<_i944.MarkNotificationRead>(),
        gh<_i232.WatchNotificationsChanges>(),
        gh<_i821.WatchNetworkStatus>(),
      ),
    );
    gh.lazySingleton<_i151.CartCubit>(
      () => _i151.CartCubit(
        gh<_i276.GetCart>(),
        gh<_i540.AddToCart>(),
        gh<_i250.ChangeCartQuantity>(),
        gh<_i640.RemoveFromCart>(),
        gh<_i155.ClearCart>(),
      ),
    );
    gh.factory<_i509.ProductDetailsCubit>(
      () => _i509.ProductDetailsCubit(
        gh<_i431.GetCachedProduct>(),
        gh<_i330.FetchProduct>(),
        gh<_i821.WatchNetworkStatus>(),
      ),
    );
    gh.factory<_i12.ExpireQrPayment>(
      () => _i12.ExpireQrPayment(gh<_i798.OrderRepository>()),
    );
    gh.factory<_i171.PlaceOrder>(
      () => _i171.PlaceOrder(gh<_i798.OrderRepository>()),
    );
    gh.factory<_i154.RestartQrPayment>(
      () => _i154.RestartQrPayment(gh<_i798.OrderRepository>()),
    );
    gh.factory<_i617.FetchOrder>(
      () => _i617.FetchOrder(gh<_i798.OrderRepository>()),
    );
    gh.factory<_i18.FetchOrders>(
      () => _i18.FetchOrders(gh<_i798.OrderRepository>()),
    );
    gh.factory<_i541.GetCachedOrder>(
      () => _i541.GetCachedOrder(gh<_i798.OrderRepository>()),
    );
    gh.factory<_i1033.GetCachedOrders>(
      () => _i1033.GetCachedOrders(gh<_i798.OrderRepository>()),
    );
    gh.factory<_i784.GetOrder>(
      () => _i784.GetOrder(gh<_i798.OrderRepository>()),
    );
    gh.factory<_i804.WatchOrdersChanges>(
      () => _i804.WatchOrdersChanges(gh<_i798.OrderRepository>()),
    );
    gh.factory<_i1028.SettingsCubit>(
      () => _i1028.SettingsCubit(
        gh<_i407.GetSettings>(),
        gh<_i728.SaveThemeMode>(),
        gh<_i238.SaveLanguage>(),
      ),
    );
    gh.factory<_i353.CategoryProductsCubit>(
      () => _i353.CategoryProductsCubit(
        gh<_i1000.GetCategory>(),
        gh<_i341.GetCachedProducts>(),
        gh<_i995.FetchProductsPage>(),
        gh<_i821.WatchNetworkStatus>(),
      ),
    );
    gh.factory<_i389.GetCachedUser>(
      () => _i389.GetCachedUser(gh<_i335.AuthRepository>()),
    );
    gh.factory<_i797.Login>(() => _i797.Login(gh<_i335.AuthRepository>()));
    gh.factory<_i925.Logout>(() => _i925.Logout(gh<_i335.AuthRepository>()));
    gh.factory<_i85.RefreshCurrentUser>(
      () => _i85.RefreshCurrentUser(gh<_i335.AuthRepository>()),
    );
    gh.factory<_i814.Register>(
      () => _i814.Register(gh<_i335.AuthRepository>()),
    );
    gh.factory<_i62.WatchSessionExpired>(
      () => _i62.WatchSessionExpired(gh<_i335.AuthRepository>()),
    );
    gh.factory<_i976.PayByCard>(
      () => _i976.PayByCard(gh<_i894.PaymentRepository>()),
    );
    gh.factory<_i132.SimulateQrBankPayment>(
      () => _i132.SimulateQrBankPayment(gh<_i894.PaymentRepository>()),
    );
    gh.factory<_i273.CheckoutCubit>(
      () => _i273.CheckoutCubit(
        gh<_i1047.GetCheckoutOptions>(),
        gh<_i171.PlaceOrder>(),
        gh<_i783.NotifyOrderCreated>(),
        gh<_i821.WatchNetworkStatus>(),
      ),
    );
    gh.factory<_i137.OrderDetailsCubit>(
      () => _i137.OrderDetailsCubit(
        gh<_i541.GetCachedOrder>(),
        gh<_i617.FetchOrder>(),
        gh<_i821.WatchNetworkStatus>(),
        gh<_i804.WatchOrdersChanges>(),
      ),
    );
    gh.singleton<_i582.AuthCubit>(
      () => _i582.AuthCubit(
        gh<_i389.GetCachedUser>(),
        gh<_i85.RefreshCurrentUser>(),
        gh<_i925.Logout>(),
        gh<_i62.WatchSessionExpired>(),
      ),
    );
    gh.factory<_i160.OrdersCubit>(
      () => _i160.OrdersCubit(
        gh<_i1033.GetCachedOrders>(),
        gh<_i18.FetchOrders>(),
        gh<_i821.WatchNetworkStatus>(),
        gh<_i804.WatchOrdersChanges>(),
      ),
    );
    gh.factory<_i710.LoginCubit>(() => _i710.LoginCubit(gh<_i797.Login>()));
    gh.factory<_i59.RegisterCubit>(
      () => _i59.RegisterCubit(gh<_i814.Register>()),
    );
    gh.factory<_i574.QrPaymentCubit>(
      () => _i574.QrPaymentCubit(
        gh<_i784.GetOrder>(),
        gh<_i24.GetCheckoutConfig>(),
        gh<_i132.SimulateQrBankPayment>(),
        gh<_i12.ExpireQrPayment>(),
        gh<_i154.RestartQrPayment>(),
        gh<_i326.NotifyPaymentSucceeded>(),
      ),
    );
    gh.singleton<_i267.AppRouter>(() => _i267.AppRouter(gh<_i582.AuthCubit>()));
    gh.factory<_i940.CardPaymentCubit>(
      () => _i940.CardPaymentCubit(
        gh<_i784.GetOrder>(),
        gh<_i976.PayByCard>(),
        gh<_i326.NotifyPaymentSucceeded>(),
        gh<_i512.Clock>(),
      ),
    );
    return this;
  }
}

class _$NetworkModule extends _i649.NetworkModule {}

class _$StorageModule extends _i94.StorageModule {}
