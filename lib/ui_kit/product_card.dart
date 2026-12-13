import 'package:material_ui/material_ui.dart';

import '../core/utils/discount.dart';
import 'app_network_image.dart';
import 'discount_badge.dart';
import 'price_text.dart';

/// Карточка товара для сеток и списков: фото, название, цена.
///
/// Принимает простые значения, а не entity `Product`: ui_kit не зависит
/// от фич.
///
/// Ripple: `InkWell` лежит **поверх** содержимого (в `Stack`), иначе
/// непрозрачное фото закрыло бы волну. `Card` с `Clip.antiAlias` обрезает
/// и фото, и волну по скруглённым углам.
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.title,
    required this.price,
    this.oldPrice,
    this.imageUrl,
    this.onTap,
  });

  final String title;
  final int price;
  final int? oldPrice;
  final String? imageUrl;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final int? percent = discountPercentFor(price, oldPrice);
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.zero,
      child: Stack(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    AppNetworkImage(url: imageUrl),
                    if (percent != null)
                      Positioned(
                        top: 8,
                        left: 8,
                        child: DiscountBadge(percent: percent),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 4),
                    PriceText(price: price, oldPrice: oldPrice),
                  ],
                ),
              ),
            ],
          ),
          Positioned.fill(
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(onTap: onTap),
            ),
          ),
        ],
      ),
    );
  }
}
