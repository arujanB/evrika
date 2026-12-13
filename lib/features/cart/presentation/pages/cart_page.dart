import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../domain/entities/cart.dart';
import '../../domain/entities/cart_item.dart';
import '../cubit/cart_cubit.dart';
import '../cubit/cart_state.dart';
import '../widgets/cart_item_tile.dart';
import '../widgets/cart_summary.dart';
import '../widgets/remove_cart_item_dialog.dart';

/// Вкладка «Корзина». Работает полностью без сети.
class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navCart)),
      body: BlocConsumer<CartCubit, CartState>(
        // SnackBar на каждую новую ошибку записи.
        listenWhen: (previous, current) =>
            current.failure != null && current.failure != previous.failure,
        listener: (context, state) =>
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(l10n.cartSaveError))),
        builder: (context, state) {
          final Cart cart = state.cart;
          if (cart.isEmpty) {
            return EmptyView(
              message: l10n.cartEmpty,
              icon: Icons.shopping_cart_outlined,
              action: FilledButton(
                onPressed: () => context.go(AppRoutes.catalog),
                child: Text(l10n.cartToCatalog),
              ),
            );
          }
          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  itemCount: cart.items.length,
                  separatorBuilder: (_, _) => const Divider(height: 1),
                  itemBuilder: (context, index) =>
                      _DismissibleCartItem(item: cart.items[index]),
                ),
              ),
              CartSummary(cart: cart, onCheckout: () => _checkout(context)),
            ],
          );
        },
      ),
    );
  }

  /// Вошедший — `push`, чтобы с оформления можно было вернуться назад.
  /// Гость — сразу на вход через `go` (см. `AppRoutes.login`): после
  /// входа redirect вернёт его на `/checkout`.
  void _checkout(BuildContext context) {
    if (context.read<AuthCubit>().state is Authenticated) {
      context.push(AppRoutes.checkout);
    } else {
      context.go(AppRoutes.withFrom(AppRoutes.login, AppRoutes.checkout));
    }
  }
}

/// Свайп влево удаляет товар, но только после подтверждения.
///
/// `confirmDismiss` ждёт ответа диалога: `false` («Отмена») — Dismissible
/// сам возвращает строку на место; `true` — строка уезжает,
/// и `onDismissed` убирает товар из корзины.
class _DismissibleCartItem extends StatelessWidget {
  const _DismissibleCartItem({required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      // Ключ по товару: Flutter должен понимать, какую строку смахнули.
      key: ValueKey(item.productId),
      direction: DismissDirection.endToStart,
      background: const _DeleteBackground(),
      confirmDismiss: (_) => showRemoveCartItemDialog(context, item.title),
      onDismissed: (_) => context.read<CartCubit>().remove(item.productId),
      child: CartItemTile(item: item),
    );
  }
}

/// Что видно под строкой, пока её тянут влево.
class _DeleteBackground extends StatelessWidget {
  const _DeleteBackground();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final Color color = theme.colorScheme.onError;
    return ColoredBox(
      color: theme.colorScheme.error,
      child: Align(
        alignment: AlignmentDirectional.centerEnd,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppLocalizations.of(context).cartRemove,
                style: theme.textTheme.titleMedium?.copyWith(color: color),
              ),
              const SizedBox(width: 8),
              Icon(Icons.delete_outline, color: color),
            ],
          ),
        ),
      ),
    );
  }
}
