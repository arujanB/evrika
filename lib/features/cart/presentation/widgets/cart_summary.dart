import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/theme_context.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../../domain/entities/cart.dart';

/// Итоги внизу корзины: сумма без скидки, скидка (если есть), к оплате
/// и кнопка «Оформить заказ». Числа считает entity [Cart].
class CartSummary extends StatelessWidget {
  const CartSummary({super.key, required this.cart, required this.onCheckout});

  final Cart cart;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surfaceContainer,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _SummaryRow(
                label: l10n.cartItemsCount(cart.totalQuantity),
                value: l10n.priceTenge(cart.subtotal),
              ),
              if (cart.discount > 0) ...[
                const SizedBox(height: 4),
                _SummaryRow(
                  label: l10n.cartDiscount,
                  value: l10n.priceMinusTenge(cart.discount),
                  valueColor: context.appColors.discount,
                ),
              ],
              const Divider(height: 24),
              _SummaryRow(
                label: l10n.cartTotal,
                value: l10n.priceTenge(cart.total),
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              PrimaryButton(label: l10n.cartCheckout, onPressed: onCheckout),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.style,
    this.valueColor,
  });

  final String label;
  final String value;
  final TextStyle? style;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final TextStyle? base = style ?? Theme.of(context).textTheme.bodyLarge;
    return Row(
      children: [
        Expanded(child: Text(label, style: base)),
        Text(value, style: base?.copyWith(color: valueColor)),
      ],
    );
  }
}
