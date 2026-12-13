import 'package:material_ui/material_ui.dart';

import '../../../../ui_kit/ui_kit.dart';
import '../../../product/domain/entities/product.dart';

/// Горизонтальная лента карточек «Популярное».
class PopularProducts extends StatelessWidget {
  const PopularProducts({
    super.key,
    required this.products,
    required this.onTap,
  });

  final List<Product> products;
  final ValueChanged<Product> onTap;

  static const double _cardWidth = 160;

  /// Фото (квадрат по ширине) + две строки названия + цена со старой ценой.
  /// Высота растёт вместе с крупным шрифтом системы.
  static double _height(BuildContext context) =>
      _cardWidth + MediaQuery.textScalerOf(context).scale(120);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _height(context),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: products.length,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final Product product = products[index];
          return SizedBox(
            width: _cardWidth,
            child: ProductCard(
              title: product.title,
              price: product.price,
              oldPrice: product.oldPrice,
              imageUrl: product.thumbnailUrl,
              onTap: () => onTap(product),
            ),
          );
        },
      ),
    );
  }
}
