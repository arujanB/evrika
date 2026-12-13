import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../domain/entities/order.dart';
import 'order_l10n.dart';

/// Плашка статуса оплаты: текст цвета статуса на его светлом фоне.
class PaymentStatusChip extends StatelessWidget {
  const PaymentStatusChip({super.key, required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final Color color = paymentStatusColor(context, order);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Text(
          paymentStatusLabel(l10n, order),
          style: Theme.of(context).textTheme.labelMedium
              ?.copyWith(color: color),
        ),
      ),
    );
  }
}
