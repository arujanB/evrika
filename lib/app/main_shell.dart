import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/l10n/generated/app_localizations.dart';
import '../features/cart/presentation/cubit/cart_cubit.dart';
import '../features/cart/presentation/cubit/cart_state.dart';
import '../ui_kit/ui_kit.dart';

/// Каркас с нижней панелью вкладок.
///
/// [navigationShell] от go_router хранит стеки всех вкладок и знает,
/// какая открыта сейчас.
class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onTap(int index) {
    // Повторный тап по открытой вкладке возвращает в её корень.
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _onTap,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: l10n.navHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.grid_view_outlined),
            selectedIcon: const Icon(Icons.grid_view),
            label: l10n.navCatalog,
          ),
          NavigationDestination(
            icon: const _CartIcon(Icons.shopping_cart_outlined),
            selectedIcon: const _CartIcon(Icons.shopping_cart),
            label: l10n.navCart,
          ),
          NavigationDestination(
            icon: const Icon(Icons.receipt_long_outlined),
            selectedIcon: const Icon(Icons.receipt_long),
            label: l10n.navOrders,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            selectedIcon: const Icon(Icons.person),
            label: l10n.navProfile,
          ),
        ],
      ),
    );
  }
}

/// Иконка вкладки «Корзина» со счётчиком штук.
///
/// `BlocSelector` перестраивает только иконку и только когда меняется
/// число, а не при любом изменении корзины.
class _CartIcon extends StatelessWidget {
  const _CartIcon(this.icon);

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<CartCubit, CartState, int>(
      selector: (state) => state.cart.totalQuantity,
      builder: (context, count) => CountBadge(count: count, child: Icon(icon)),
    );
  }
}
