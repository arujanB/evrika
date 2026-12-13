import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../../domain/entities/product.dart';
import '../cubit/product_details_cubit.dart';
import '../cubit/product_details_state.dart';
import '../widgets/product_cart_action.dart';
import '../widgets/product_gallery.dart';
import '../widgets/product_specs.dart';
import '../widgets/product_stock.dart';

/// Карточка товара. [ProductDetailsCubit] даёт роутер,
/// `CartCubit` — приложение (он общий).
class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(),
      // Кнопка корзины прибита к низу экрана, пока товар загружен.
      bottomNavigationBar:
          BlocSelector<ProductDetailsCubit, ProductDetailsState, Product?>(
            selector: (state) => state.product,
            builder: (context, product) => product == null
                ? const SizedBox.shrink()
                : SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                      child: ProductCartAction(product: product),
                    ),
                  ),
          ),
      body: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
        builder: (context, state) {
          final cubit = context.read<ProductDetailsCubit>();
          final Product? product = state.product;
          if (product == null) {
            if (state.failure case final failure?) {
              return ErrorView(
                message: failureMessage(l10n, failure),
                onRetry: () => cubit.load(state.productId),
              );
            }
            return const LoadingView();
          }
          return Column(
            children: [
              if (state.isOffline) OfflineBanner(updatedAt: state.updatedAt),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: cubit.refresh,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      ProductGallery(images: product.images),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: _ProductInfo(product: product),
                      ),
                    ],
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

class _ProductInfo extends StatelessWidget {
  const _ProductInfo({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final int? percent = product.discountPercent;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(product.title, style: theme.textTheme.headlineSmall),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PriceText(
              price: product.price,
              oldPrice: product.oldPrice,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              oldPriceStyle: theme.textTheme.bodyLarge,
            ),
            if (percent != null) ...[
              const SizedBox(width: 12),
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: DiscountBadge(percent: percent),
              ),
            ],
          ],
        ),
        const SizedBox(height: 12),
        ProductStock(stock: product.stock),
        if (product.description.isNotEmpty) ...[
          const SizedBox(height: 24),
          Text(l10n.productDescription, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(product.description, style: theme.textTheme.bodyMedium),
        ],
        if (product.specs.isNotEmpty) ...[
          const SizedBox(height: 24),
          Text(l10n.productSpecs, style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          ProductSpecs(specs: product.specs),
        ],
      ],
    );
  }
}
