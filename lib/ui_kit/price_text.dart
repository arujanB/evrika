import 'package:material_ui/material_ui.dart';

import '../core/l10n/generated/app_localizations.dart';

/// Цена и, если есть скидка, зачёркнутая старая цена под ней.
/// Формат по локали: «649 990 ₸».
class PriceText extends StatelessWidget {
  const PriceText({
    super.key,
    required this.price,
    this.oldPrice,
    this.style,
    this.oldPriceStyle,
  });

  final int price;
  final int? oldPrice;

  /// Стиль цены. По умолчанию — `titleMedium` жирным.
  final TextStyle? style;

  /// Стиль старой цены. По умолчанию — `bodySmall`.
  final TextStyle? oldPriceStyle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final int? oldPrice = this.oldPrice;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.priceTenge(price),
          style:
              style ??
              theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        if (oldPrice != null && oldPrice > price)
          Text(
            l10n.priceTenge(oldPrice),
            style: (oldPriceStyle ?? theme.textTheme.bodySmall)?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              decoration: TextDecoration.lineThrough,
            ),
          ),
      ],
    );
  }
}
