import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../cubit/category_products_cubit.dart';
import '../cubit/category_products_state.dart';
import '../widgets/category_l10n.dart';

/// Товары категории: сетка карточек, подгрузка при прокрутке.
/// [CategoryProductsCubit] даёт роутер.
class CategoryProductsPage extends StatelessWidget {
  const CategoryProductsPage({super.key, required this.categoryId});

  final String categoryId;

  /// Сколько пикселей до конца списка, когда пора грузить следующую страницу.
  static const double _loadMoreThreshold = 600;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(categoryTitle(l10n, categoryId))),
      body: BlocBuilder<CategoryProductsCubit, CategoryProductsState>(
        builder: (context, state) {
          final cubit = context.read<CategoryProductsCubit>();
          if (state.items.isEmpty) {
            if (state.isLoading) return const LoadingView();
            if (state.failure case final failure?) {
              return ErrorView(
                message: failureMessage(l10n, failure),
                onRetry: () => cubit.load(categoryId),
              );
            }
            return EmptyView(
              message: l10n.catalogNoProducts,
              icon: categoryIcon(categoryId),
            );
          }
          return Column(
            children: [
              if (state.isOffline) OfflineBanner(updatedAt: state.updatedAt),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: cubit.refresh,
                  // ScrollMetricsNotification приходит и без прокрутки, когда
                  // меняется длина списка: если страница не заполнила экран,
                  // следующая всё равно подгрузится.
                  child: NotificationListener<Notification>(
                    onNotification: (notification) {
                      final ScrollMetrics? metrics = switch (notification) {
                        ScrollNotification(:final metrics) => metrics,
                        ScrollMetricsNotification(:final metrics) => metrics,
                        _ => null,
                      };
                      if (metrics != null &&
                          metrics.extentAfter < _loadMoreThreshold) {
                        cubit.loadMore();
                      }
                      return false;
                    },
                    child: CustomScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        SliverPadding(
                          padding: const EdgeInsets.all(12),
                          sliver: SliverGrid.builder(
                            gridDelegate:
                                const SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent: 220,
                                  childAspectRatio: 0.56,
                                  mainAxisSpacing: 12,
                                  crossAxisSpacing: 12,
                                ),
                            itemCount: state.items.length,
                            itemBuilder: (context, index) {
                              final product = state.items[index];
                              return ProductCard(
                                title: product.title,
                                price: product.price,
                                oldPrice: product.oldPrice,
                                imageUrl: product.thumbnailUrl,
                                // push: карточка поверх вкладок,
                                // «назад» вернёт к списку на то же место.
                                onTap: () => context.push(
                                  AppRoutes.productDetails(product.id),
                                ),
                              );
                            },
                          ),
                        ),
                        SliverToBoxAdapter(child: _ListFooter(state: state)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Низ списка: индикатор подгрузки или «Повторить».
class _ListFooter extends StatelessWidget {
  const _ListFooter({required this.state});

  final CategoryProductsState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (state.isLoadingMore) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (state.loadMoreFailure case final failure?) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(failureMessage(l10n, failure), textAlign: TextAlign.center),
            TextButton(
              onPressed: context.read<CategoryProductsCubit>().retryLoadMore,
              child: Text(l10n.commonRetry),
            ),
          ],
        ),
      );
    }
    return const SizedBox(height: 16);
  }
}
