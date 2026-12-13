import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/network/network_info.dart';
import 'package:evrika_shop/core/network/watch_network_status.dart';
import 'package:evrika_shop/core/storage/cached.dart';
import 'package:evrika_shop/features/catalog/domain/entities/category.dart';
import 'package:evrika_shop/features/catalog/domain/repositories/category_repository.dart';
import 'package:evrika_shop/features/catalog/domain/usecases/fetch_categories.dart';
import 'package:evrika_shop/features/catalog/domain/usecases/get_cached_categories.dart';
import 'package:evrika_shop/features/catalog/presentation/cubit/categories_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';

class MockCategoryRepository extends Mock implements CategoryRepository {}

class MockNetworkInfo extends Mock implements NetworkInfo {}

/// [WatchNetworkStatus] поверх [stream] (по умолчанию — сеть не меняется).
WatchNetworkStatus testWatchNetworkStatus([
  Stream<bool> stream = const Stream.empty(),
]) {
  final info = MockNetworkInfo();
  when(() => info.onStatusChange).thenAnswer((_) => stream);
  return WatchNetworkStatus(info);
}

/// Регистрирует в get_it [CategoriesCubit] для тестов всего приложения:
/// роутер создаёт его при открытии вкладки «Каталог».
/// Без [categories] сервер «недоступен», а кэша нет.
void registerTestCatalog({List<Category>? categories}) {
  final repository = MockCategoryRepository();
  when(repository.getCachedCategories)
      .thenAnswer((_) async => const Success(null));
  when(repository.fetchCategories).thenAnswer(
    (_) async => categories == null
        ? const Err(NetworkFailure())
        : Success(Cached(categories, DateTime(2026, 12, 13))),
  );
  final getIt = GetIt.instance;
  if (getIt.isRegistered<CategoriesCubit>()) {
    getIt.unregister<CategoriesCubit>();
  }
  getIt.registerFactory<CategoriesCubit>(
    () => CategoriesCubit(
      GetCachedCategories(repository),
      FetchCategories(repository),
      testWatchNetworkStatus(),
    ),
  );
}
