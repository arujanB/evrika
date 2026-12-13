import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../ui_kit/ui_kit.dart';

/// Оформление заказа. Пока заглушка; гостя сюда не пустит redirect.
class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.checkoutTitle)),
      body: EmptyView(
        message: l10n.stubMessage,
        icon: Icons.local_shipping_outlined,
      ),
    );
  }
}
