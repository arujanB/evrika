import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../../domain/entities/order.dart';
import 'order_l10n.dart';
import 'shipment_timeline.dart';

/// Отправление: номер «12-1», РЦ, состав и лента статусов.
class ShipmentCard extends StatelessWidget {
  const ShipmentCard({
    super.key,
    required this.orderId,
    required this.shipment,
  });

  final String orderId;
  final Shipment shipment;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final TextStyle? muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.shipmentTitle('$orderId-${shipment.id}'),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(l10n.shipmentDc(dcCity(l10n, shipment.dcId)), style: muted),
            const SizedBox(height: 12),
            for (final OrderItem item in shipment.items)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    SizedBox.square(
                      dimension: 48,
                      child: AppNetworkImage(url: item.imageUrl),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            l10n.orderItemLine(item.quantity, item.price),
                            style: muted,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            const Divider(height: 24),
            ShipmentTimeline(shipment: shipment),
          ],
        ),
      ),
    );
  }
}
