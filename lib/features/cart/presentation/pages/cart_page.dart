import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../ui_kit/ui_kit.dart';

/// Вкладка «Корзина». Пока заглушка.
class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navCart)),
      body: EmptyView(
        message: l10n.stubMessage,
        icon: Icons.shopping_cart_outlined,
      ),
    );
  }
}
