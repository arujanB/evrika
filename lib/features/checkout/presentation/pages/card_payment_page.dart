import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/utils/card_mask.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../../orders/domain/entities/order.dart';
import '../../domain/demo_cards.dart';
import '../cubit/card_payment_cubit.dart';
import '../cubit/card_payment_state.dart';
import '../widgets/card_input_formatters.dart';
import '../widgets/payment_messages.dart';

/// Оплата картой. [CardPaymentCubit] даёт роутер.
class CardPaymentPage extends StatefulWidget {
  const CardPaymentPage({super.key, required this.orderId, this.repay = false});

  final String orderId;

  /// Оплата со страницы заказа (`?repay=1`): корзину не трогаем —
  /// там уже могут быть новые товары, — а после оплаты идём к заказу.
  final bool repay;

  @override
  State<CardPaymentPage> createState() => _CardPaymentPageState();
}

class _CardPaymentPageState extends State<CardPaymentPage> {
  final TextEditingController _number = TextEditingController();
  final TextEditingController _expiry = TextEditingController();
  final TextEditingController _cvv = TextEditingController();

  @override
  void dispose() {
    _number.dispose();
    _expiry.dispose();
    _cvv.dispose();
    super.dispose();
  }

  void _pay() {
    FocusScope.of(context).unfocus();
    context.read<CardPaymentCubit>().pay(
      number: _number.text,
      expiry: _expiry.text,
      cvv: _cvv.text,
    );
  }

  Future<void> _onPaid() async {
    final router = GoRouter.of(context);
    if (widget.repay) {
      router.go(AppRoutes.orderDetails(widget.orderId));
      return;
    }
    await context.read<CartCubit>().clear();
    router.go(AppRoutes.checkoutSuccess(widget.orderId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.cardTitle)),
      body: BlocConsumer<CardPaymentCubit, CardPaymentState>(
        listenWhen: (previous, current) =>
            current.paid != previous.paid ||
            current.declined != previous.declined ||
            current.payFailure != previous.payFailure,
        listener: (context, state) {
          if (state.paid) {
            _onPaid();
            return;
          }
          final String? message = state.declined
              ? l10n.paymentDeclined
              : switch (state.payFailure) {
                  final Failure failure => paymentFailureText(l10n, failure),
                  null => null,
                };
          if (message != null) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(message)));
          }
        },
        builder: (context, state) {
          final Order? order = state.order;
          if (order == null) {
            if (state.loadFailure case final Failure failure?) {
              return ErrorView(
                message: failureMessage(l10n, failure),
                onRetry: () =>
                    context.read<CardPaymentCubit>().load(widget.orderId),
              );
            }
            return const LoadingView();
          }
          return _CardForm(
            state: state,
            order: order,
            number: _number,
            expiry: _expiry,
            cvv: _cvv,
            onPay: _pay,
          );
        },
      ),
    );
  }
}

class _CardForm extends StatelessWidget {
  const _CardForm({
    required this.state,
    required this.order,
    required this.number,
    required this.expiry,
    required this.cvv,
    required this.onPay,
  });

  final CardPaymentState state;
  final Order order;
  final TextEditingController number;
  final TextEditingController expiry;
  final TextEditingController cvv;
  final VoidCallback onPay;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    // Поля неактивны, пока идёт оплата: номер не поменяется на полпути.
    final bool enabled = !state.isPaying && !state.paid;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          l10n.orderSuccessNumber(order.id),
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 16),
        TextField(
          controller: number,
          enabled: enabled,
          keyboardType: TextInputType.number,
          inputFormatters: const [cardNumberFormatter],
          autofillHints: const [AutofillHints.creditCardNumber],
          decoration: InputDecoration(
            labelText: l10n.cardNumber,
            hintText: l10n.cardNumberHint,
            prefixIcon: const Icon(Icons.credit_card),
            errorText: cardFieldErrorText(l10n, state.numberError),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextField(
                controller: expiry,
                enabled: enabled,
                keyboardType: TextInputType.number,
                inputFormatters: const [expiryFormatter],
                autofillHints: const [AutofillHints.creditCardExpirationDate],
                decoration: InputDecoration(
                  labelText: l10n.cardExpiry,
                  hintText: l10n.cardExpiryHint,
                  errorText: cardFieldErrorText(l10n, state.expiryError),
                  errorMaxLines: 2,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TextField(
                controller: cvv,
                enabled: enabled,
                obscureText: true,
                keyboardType: TextInputType.number,
                inputFormatters: const [cvvFormatter],
                autofillHints: const [AutofillHints.creditCardSecurityCode],
                decoration: InputDecoration(
                  labelText: l10n.cardCvv,
                  errorText: cardFieldErrorText(l10n, state.cvvError),
                  errorMaxLines: 2,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: l10n.cardPayAmount(l10n.priceTenge(order.total)),
          isLoading: state.isPaying,
          onPressed: enabled ? onPay : null,
        ),
        const SizedBox(height: 16),
        Text(
          l10n.cardTestHint(formatCardNumber(declinedTestCardNumber)),
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
