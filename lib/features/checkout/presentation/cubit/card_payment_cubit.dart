import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/utils/clock.dart';
import '../../../notifications/domain/usecases/notify_payment_succeeded.dart';
import '../../../orders/domain/entities/order_enums.dart';
import '../../../orders/domain/usecases/get_order.dart';
import '../../domain/usecases/pay_by_card.dart';
import '../../domain/validation/card_validator.dart';
import 'card_payment_state.dart';

/// Оплата заказа картой.
@injectable
class CardPaymentCubit extends Cubit<CardPaymentState> {
  CardPaymentCubit(
    this._getOrder,
    this._payByCard,
    this._notifyPaid,
    this._clock,
  ) : super(const CardPaymentState());

  final GetOrder _getOrder;
  final PayByCard _payByCard;
  final NotifyPaymentSucceeded _notifyPaid;
  final Clock _clock;

  Future<void> load(String orderId) async {
    emit(state.copyWith(loadFailure: null));
    final result = await _getOrder(orderId);
    if (isClosed) return;
    switch (result) {
      case Success(:final value):
        emit(
          state.copyWith(
            order: value,
            // Уже оплачен (например, вернулись на экран) — сразу успех.
            paid: value.paymentStatus == PaymentStatus.paid,
          ),
        );
      case Err(:final failure):
        emit(state.copyWith(loadFailure: failure));
    }
  }

  /// Проверить поля и оплатить. Пока идёт оплата или уже оплачено,
  /// повторные вызовы (двойное нажатие) ничего не делают.
  Future<void> pay({
    required String number,
    required String expiry,
    required String cvv,
  }) async {
    final order = state.order;
    if (order == null || state.isPaying || state.paid) return;
    final numberError = CardValidator.number(number);
    final expiryError = CardValidator.expiry(expiry, _clock.now());
    final cvvError = CardValidator.cvv(cvv);
    emit(
      state.copyWith(
        numberError: numberError,
        expiryError: expiryError,
        cvvError: cvvError,
        declined: false,
        payFailure: null,
      ),
    );
    if (numberError != null || expiryError != null || cvvError != null) {
      return;
    }
    emit(state.copyWith(isPaying: true));
    final result = await _payByCard(order.id, number);
    if (isClosed) return;
    switch (result) {
      case Success(value: PaymentStatus.paid):
        // Только здесь, а не в load: вернулись на экран уже оплаченного
        // заказа — второго уведомления не будет.
        unawaited(_notifyPaid(order));
        emit(state.copyWith(isPaying: false, paid: true));
      case Success():
        emit(state.copyWith(isPaying: false, declined: true));
      case Err(:final failure):
        emit(state.copyWith(isPaying: false, payFailure: failure));
    }
  }
}
