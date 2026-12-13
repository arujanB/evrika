import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../cubit/categories_cubit.dart';
import '../cubit/categories_state.dart';
import '../widgets/category_tile.dart';

/// Вкладка «Каталог»: сетка категорий. [CategoriesCubit] даёт роутер.
class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navCatalog)),
      body: BlocBuilder<CategoriesCubit, CategoriesState>(
        builder: (context, state) {
          final cubit = context.read<CategoriesCubit>();
          if (state.categories.isEmpty) {
            if (state.isLoading) return const LoadingView();
            if (state.failure case final failure?) {
              return ErrorView(
                message: failureMessage(l10n, failure),
                onRetry: cubit.load,
              );
            }
            return EmptyView(
              message: l10n.catalogEmpty,
              icon: Icons.grid_view_outlined,
            );
          }
          return Column(
            children: [
              if (state.isOffline) OfflineBanner(updatedAt: state.updatedAt),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: cubit.refresh,
                  child: GridView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 240,
                          childAspectRatio: 1.3,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                        ),
                    itemCount: state.categories.length,
                    itemBuilder: (context, index) {
                      final String id = state.categories[index].id;
                      return CategoryTile(
                        categoryId: id,
                        // go: экран товаров откроется внутри вкладки,
                        // «назад» вернёт к категориям.
                        onTap: () => context.go(AppRoutes.categoryProducts(id)),
                      );
                    },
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
