import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../cart/domain/entities/cart.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/entities/order_enums.dart';
import '../../domain/entities/checkout_options.dart';
import '../../domain/validation/order_draft_validator.dart';
import '../cubit/checkout_cubit.dart';
import '../cubit/checkout_state.dart';
import '../widgets/checkout_messages.dart';
import '../widgets/payment_method_picker.dart';
import '../widgets/store_picker.dart';

/// Оформление заказа. [CheckoutCubit] даёт роутер; гостя сюда
/// не пустит redirect.
class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final TextEditingController _address = TextEditingController();

  @override
  void dispose() {
    _address.dispose();
    super.dispose();
  }

  void _submit() {
    // redirect гарантирует вход; проверка — на случай выхода в другой вкладке.
    final AuthState auth = context.read<AuthCubit>().state;
    if (auth is! Authenticated) return;
    context.read<CheckoutCubit>().placeOrder(
      userId: auth.user.id,
      items: context.read<CartCubit>().state.cart.items,
      address: _address.text,
    );
  }

  /// Заказ создан. Карта и QR — на оплату вместо этого экрана
  /// («назад» с оплаты вернёт в корзину). При получении — сразу готово.
  Future<void> _onPlaced(Order order) async {
    switch (order.paymentMethod) {
      case PaymentMethod.card:
        context.pushReplacement(AppRoutes.checkoutCard(order.id));
      case PaymentMethod.qr:
        context.pushReplacement(AppRoutes.checkoutQr(order.id));
      case PaymentMethod.cash:
        final router = GoRouter.of(context);
        await context.read<CartCubit>().clear();
        router.go(AppRoutes.checkoutSuccess(order.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.checkoutTitle)),
      body: BlocConsumer<CheckoutCubit, CheckoutState>(
        listener: (context, state) {
          if (state.placedOrder case final Order order?) {
            _onPlaced(order);
          } else if (state.submitFailure case final Failure failure?) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(submitFailureText(l10n, failure))),
            );
          }
        },
        listenWhen: (previous, current) =>
            current.placedOrder != previous.placedOrder ||
            current.submitFailure != previous.submitFailure,
        builder: (context, state) {
          final CheckoutOptions? options = state.options;
          if (options == null) {
            if (state.loadFailure case final Failure failure?) {
              return ErrorView(
                message: failure is NetworkFailure
                    ? l10n.checkoutOffline
                    : failureMessage(l10n, failure),
                onRetry: context.read<CheckoutCubit>().load,
              );
            }
            return const LoadingView();
          }
          final Cart cart = context.watch<CartCubit>().state.cart;
          if (cart.isEmpty) {
            return EmptyView(
              message: l10n.cartEmpty,
              icon: Icons.shopping_cart_outlined,
            );
          }
          return _CheckoutForm(
            state: state,
            options: options,
            cart: cart,
            address: _address,
            onSubmit: _submit,
          );
        },
      ),
    );
  }
}

class _CheckoutForm extends StatelessWidget {
  const _CheckoutForm({
    required this.state,
    required this.options,
    required this.cart,
    required this.address,
    required this.onSubmit,
  });

  final CheckoutState state;
  final CheckoutOptions options;
  final Cart cart;
  final TextEditingController address;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cubit = context.read<CheckoutCubit>();
    final OrderDraftError? error = state.draftError;
    // Ошибки, которые не привязаны к полю, показываем над кнопкой.
    final String? generalError = switch (error) {
      final e?
          when e == OrderDraftError.emptyCart ||
              e == OrderDraftError.cashUnavailable =>
        orderDraftErrorText(l10n, e),
      _ => null,
    };
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 16),
            children: [
              _SectionTitle(l10n.checkoutDeliveryTitle),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SegmentedButton<DeliveryType>(
                  segments: [
                    ButtonSegment(
                      value: DeliveryType.pickup,
                      label: Text(l10n.deliveryPickup),
                      icon: const Icon(Icons.storefront_outlined),
                    ),
                    ButtonSegment(
                      value: DeliveryType.delivery,
                      label: Text(l10n.deliveryCourier),
                      icon: const Icon(Icons.local_shipping_outlined),
                    ),
                  ],
                  selected: {state.deliveryType},
                  // SegmentedButton отдаёт множество: у нас выбор всегда один.
                  onSelectionChanged: (s) => cubit.selectDeliveryType(s.first),
                ),
              ),
              const SizedBox(height: 8),
              if (state.deliveryType == DeliveryType.delivery)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    controller: address,
                    textCapitalization: TextCapitalization.sentences,
                    maxLines: 2,
                    minLines: 1,
                    decoration: InputDecoration(
                      labelText: l10n.checkoutAddress,
                      hintText: l10n.checkoutAddressHint,
                      errorText: error == OrderDraftError.addressRequired
                          ? l10n.checkoutAddressError
                          : null,
                    ),
                  ),
                )
              else ...[
                StorePicker(
                  stores: options.stores,
                  selectedId: state.storeId,
                  onSelected: cubit.selectStore,
                ),
                if (error == OrderDraftError.storeRequired)
                  _ErrorText(l10n.checkoutStoreError),
              ],
              const SizedBox(height: 16),
              _SectionTitle(l10n.checkoutPaymentTitle),
              PaymentMethodPicker(
                selected: state.paymentMethod,
                cashEnabled: state.cashOnDeliveryEnabled,
                onSelected: cubit.selectPaymentMethod,
              ),
            ],
          ),
        ),
        Material(
          color: theme.colorScheme.surfaceContainer,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (generalError != null) ...[
                    _ErrorText(generalError),
                    const SizedBox(height: 8),
                  ],
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.cartTotal,
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      Text(
                        l10n.priceTenge(cart.total),
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  PrimaryButton(
                    label: l10n.checkoutConfirm,
                    isLoading: state.isSubmitting,
                    onPressed: onSubmit,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
    child: Text(text, style: Theme.of(context).textTheme.titleMedium),
  );
}

class _ErrorText extends StatelessWidget {
  const _ErrorText(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        text,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.error,
        ),
      ),
    );
  }
}
