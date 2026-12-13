import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/theme_context.dart';
import '../../../../ui_kit/ui_kit.dart';

/// «Заказ оформлен»: номер и переход к заказам. Открывается через `go`,
/// поэтому «назад» на оформление или оплату уже не ведёт.
class OrderSuccessPage extends StatelessWidget {
  const OrderSuccessPage({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              Icon(
                Icons.check_circle_outline,
                size: 96,
                color: context.appColors.success,
              ),
              const SizedBox(height: 24),
              Text(
                l10n.orderSuccessTitle,
                style: theme.textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.orderSuccessNumber(orderId),
                style: theme.textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              PrimaryButton(
                label: l10n.orderSuccessToOrders,
                onPressed: () => context.go(AppRoutes.orders),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
