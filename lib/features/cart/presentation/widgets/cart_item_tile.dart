import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../../domain/entities/cart_item.dart';
import '../cubit/cart_cubit.dart';

/// Строка корзины: фото и название (тап — карточка товара), цена за штуку
/// и счётчик количества от 1 до остатка.
///
/// Нажимаются только фото и название, а не вся строка: иначе тап по
/// неактивной «+» открыл бы карточку товара.
class CartItemTile extends StatelessWidget {
  const CartItemTile({super.key, required this.item});

  final CartItem item;

  static const double _imageSize = 80;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final bool atMax = item.quantity >= item.stock;
    void openProduct() =>
        context.push(AppRoutes.productDetails(item.productId));
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: openProduct,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox.square(
                dimension: _imageSize,
                child: AppNetworkImage(url: item.imageUrl),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: openProduct,
                  child: Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(height: 4),
                PriceText(price: item.price, oldPrice: item.oldPrice),
                const SizedBox(height: 8),
                QuantityStepper(
                  value: item.quantity,
                  max: item.stock,
                  onChanged: (value) => context
                      .read<CartCubit>()
                      .changeQuantity(item.productId, value),
                ),
                if (atMax) ...[
                  const SizedBox(height: 4),
                  Text(
                    l10n.cartMaxStock,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
