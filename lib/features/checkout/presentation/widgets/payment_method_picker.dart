import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../orders/domain/entities/order_enums.dart';

/// Выбор способа оплаты. «При получении» — только если [cashEnabled].
class PaymentMethodPicker extends StatelessWidget {
  const PaymentMethodPicker({
    super.key,
    required this.selected,
    required this.cashEnabled,
    required this.onSelected,
  });

  final PaymentMethod selected;
  final bool cashEnabled;
  final ValueChanged<PaymentMethod> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return RadioGroup<PaymentMethod>(
      groupValue: selected,
      onChanged: (method) {
        if (method != null) onSelected(method);
      },
      child: Column(
        children: [
          RadioListTile<PaymentMethod>(
            value: PaymentMethod.card,
            title: Text(l10n.paymentCard),
            secondary: const Icon(Icons.credit_card),
          ),
          RadioListTile<PaymentMethod>(
            value: PaymentMethod.qr,
            title: Text(l10n.paymentQr),
            secondary: const Icon(Icons.qr_code_2),
          ),
          if (cashEnabled)
            RadioListTile<PaymentMethod>(
              value: PaymentMethod.cash,
              title: Text(l10n.paymentCash),
              secondary: const Icon(Icons.payments_outlined),
            ),
        ],
      ),
    );
  }
}
