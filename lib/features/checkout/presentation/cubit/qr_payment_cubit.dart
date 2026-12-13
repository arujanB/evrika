import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart' hide Order;

import '../../../../core/error/result.dart';
import '../../../notifications/domain/usecases/notify_payment_succeeded.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/entities/order_enums.dart';
import '../../../orders/domain/usecases/get_order.dart';
import '../../domain/entities/checkout_config.dart';
import '../../domain/usecases/expire_qr_payment.dart';
import '../../domain/usecases/get_checkout_config.dart';
import '../../domain/usecases/restart_qr_payment.dart';
import '../../domain/usecases/simulate_qr_bank_payment.dart';
import 'qr_payment_state.dart';

/// Оплата по QR. Пока QR на экране, работают три таймера:
/// - каждую секунду — обратный отсчёт; дошёл до нуля → QR истёк;
/// - раз в `qrPollInterval` — спрашиваем статус заказа (оплатил ли банк);
/// - один раз через `qrAutoPayDelay` — имитация: «банк» оплачивает сам.
///
/// Все таймеры отменяются в [close]: ушли с экрана — запросов больше нет.
@injectable
class QrPaymentCubit extends Cubit<QrPaymentState> {
  QrPaymentCubit(
    this._getOrder,
    this._getConfig,
    this._simulateBank,
    this._expire,
    this._restart,
    this._notifyPaid,
  ) : super(const QrPaymentState());

  final GetOrder _getOrder;
  final GetCheckoutConfig _getConfig;
  final SimulateQrBankPayment _simulateBank;
  final ExpireQrPayment _expire;
  final RestartQrPayment _restart;
  final NotifyPaymentSucceeded _notifyPaid;

  Timer? _countdown;
  Timer? _poll;
  Timer? _autoPay;

  /// Опрос уже идёт: следующий тик не запускает второй запрос.
  bool _polling = false;

  Future<void> start(String orderId) async {
    _cancelTimers();
    emit(const QrPaymentState());
    final (Result<Order> order, Result<CheckoutConfig> config) = await (
      _getOrder(orderId),
      _getConfig(),
    ).wait;
    if (isClosed) return;
    switch ((order, config)) {
      case (Err(:final failure), _) || (_, Err(:final failure)):
        emit(state.copyWith(stage: QrPaymentStage.error, failure: failure));
      case (Success(value: final o), Success(value: final c)):
        emit(state.copyWith(order: o, config: c));
        switch (o.paymentStatus) {
          case PaymentStatus.paid:
            emit(state.copyWith(stage: QrPaymentStage.paid));
          case PaymentStatus.pending:
            _startWaiting();
          // QR уже истёк или прошлый платёж не прошёл — предлагаем повторить.
          case PaymentStatus.expired || PaymentStatus.failed:
            emit(state.copyWith(stage: QrPaymentStage.expired));
        }
    }
  }

  /// «Повторить» после истечения: тот же заказ снова ждёт оплаты.
  Future<void> retry() async {
    final Order? order = state.order;
    if (order == null ||
        state.stage != QrPaymentStage.expired ||
        state.isRestarting) {
      return;
    }
    emit(state.copyWith(isRestarting: true, failure: null));
    final result = await _restart(order.id);
    if (isClosed) return;
    switch (result) {
      case Success(:final value):
        emit(state.copyWith(isRestarting: false, order: value));
        _startWaiting();
      case Err(:final failure):
        emit(state.copyWith(isRestarting: false, failure: failure));
    }
  }

  void _startWaiting() {
    final CheckoutConfig? config = state.config;
    if (config == null) return;
    emit(
      state.copyWith(
        stage: QrPaymentStage.waiting,
        remaining: config.qrTimeout,
      ),
    );
    _countdown = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    _poll = Timer.periodic(config.qrPollInterval, (_) => _checkStatus());
    _autoPay = Timer(config.qrAutoPayDelay, _payByBank);
  }

  void _tick() {
    final Duration left = state.remaining - const Duration(seconds: 1);
    if (left > Duration.zero) {
      emit(state.copyWith(remaining: left));
    } else {
      _onTimeout();
    }
  }

  Future<void> _checkStatus() async {
    final Order? order = state.order;
    if (order == null || _polling) return;
    _polling = true;
    final result = await _getOrder(order.id);
    _polling = false;
    // Ошибка сети при опросе не страшна: спросим на следующем тике.
    if (result case Success(value: Order(paymentStatus: PaymentStatus.paid))) {
      _onPaid();
    }
  }

  Future<void> _payByBank() async {
    final Order? order = state.order;
    if (order == null) return;
    final result = await _simulateBank(order.id);
    if (result case Success(value: PaymentStatus.paid)) _onPaid();
  }

  Future<void> _onTimeout() async {
    final Order? order = state.order;
    _cancelTimers();
    emit(
      state.copyWith(stage: QrPaymentStage.expired, remaining: Duration.zero),
    );
    if (order == null) return;
    // Банк мог успеть оплатить в последнюю секунду — тогда это успех.
    final result = await _expire(order.id);
    if (result case Success(value: PaymentStatus.paid)) _onPaid();
  }

  void _onPaid() {
    if (isClosed || state.stage == QrPaymentStage.paid) return;
    _cancelTimers();
    // Один раз: повторный вызов отсекает проверка stage выше. Заказ,
    // оплаченный до открытия экрана, сюда не попадает (см. start).
    final Order? order = state.order;
    if (order != null) unawaited(_notifyPaid(order));
    emit(state.copyWith(stage: QrPaymentStage.paid));
  }

  void _cancelTimers() {
    _countdown?.cancel();
    _poll?.cancel();
    _autoPay?.cancel();
    _countdown = _poll = _autoPay = null;
  }

  @override
  Future<void> close() {
    _cancelTimers();
    return super.close();
  }
}
