import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../../cart/presentation/cubit/cart_state.dart';
import '../../domain/entities/product.dart';

/// Низ карточки товара: «В корзину» или, если товар уже в корзине,
/// счётчик количества. «−» на единице убирает товар из корзины.
class ProductCartAction extends StatelessWidget {
  const ProductCartAction({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    // Перестраиваемся, только когда меняется количество этого товара.
    return BlocSelector<CartCubit, CartState, int>(
      selector: (state) => state.cart.quantityOf(product.id),
      builder: (context, quantity) {
        final cart = context.read<CartCubit>();
        if (quantity == 0) {
          // Нет в наличии — кнопка неактивна (причину пишет ProductStock).
          return PrimaryButton(
            label: l10n.cartAddToCart,
            onPressed: product.stock > 0 ? () => cart.add(product) : null,
          );
        }
        final bool atMax = quantity >= product.stock;
        return Row(
          children: [
            Expanded(
              child: Text(
                atMax ? l10n.cartMaxStock : l10n.cartInCart,
                style: theme.textTheme.titleMedium,
              ),
            ),
            QuantityStepper(
              value: quantity,
              min: 0,
              max: product.stock,
              // «+» добавляет через карточку: заодно обновится снимок
              // товара в корзине (свежие цена и остаток).
              onChanged: (value) => value > quantity
                  ? cart.add(product)
                  : cart.changeQuantity(product.id, value),
            ),
          ],
        );
      },
    );
  }
}
