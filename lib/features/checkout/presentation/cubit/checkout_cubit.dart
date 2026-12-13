import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart' hide Order;

import '../../../../core/error/result.dart';
import '../../../../core/network/watch_network_status.dart';
import '../../../cart/domain/entities/cart_item.dart';
import '../../../notifications/domain/usecases/notify_order_created.dart';
import '../../../orders/domain/entities/order_draft.dart';
import '../../../orders/domain/entities/order_enums.dart';
import '../../domain/entities/store.dart';
import '../../domain/usecases/get_checkout_options.dart';
import '../../domain/usecases/place_order.dart';
import '../../domain/validation/order_draft_validator.dart';
import 'checkout_state.dart';

/// Оформление заказа: способ получения, магазин, способ оплаты, создание.
@injectable
class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit(
    this._getOptions,
    this._placeOrder,
    this._notifyOrderCreated,
    WatchNetworkStatus watchNetwork,
  ) : super(const CheckoutState()) {
    // Сеть появилась, а данных нет — загружаем сами, без «Повторить».
    _networkSubscription = watchNetwork().listen((online) {
      if (online && state.options == null) load();
    });
  }

  final GetCheckoutOptions _getOptions;
  final PlaceOrder _placeOrder;
  final NotifyOrderCreated _notifyOrderCreated;
  late final StreamSubscription<bool> _networkSubscription;

  Future<void> load() async {
    if (state.isLoading) return;
    emit(state.copyWith(isLoading: true, loadFailure: null));
    final result = await _getOptions();
    if (isClosed) return;
    switch (result) {
      case Success(:final value):
        final bool cash = value.config.cashOnDeliveryEnabled;
        emit(
          state.copyWith(
            isLoading: false,
            options: value,
            // Наличные выключили — возвращаемся к карте.
            paymentMethod: !cash && state.paymentMethod == PaymentMethod.cash
                ? PaymentMethod.card
                : state.paymentMethod,
            // Единственный магазин выбираем сразу.
            storeId:
                state.storeId ??
                (value.stores.length == 1 ? value.stores.single.id : null),
          ),
        );
      case Err(:final failure):
        emit(state.copyWith(isLoading: false, loadFailure: failure));
    }
  }

  /// «Город, адрес» магазина [storeId] — снимок для заказа.
  String? _storeAddress(int? storeId) {
    for (final Store s in state.options?.stores ?? const <Store>[]) {
      if (s.id == storeId) return '${s.city}, ${s.address}';
    }
    return null;
  }

  void selectDeliveryType(DeliveryType type) =>
      emit(state.copyWith(deliveryType: type, draftError: null));

  void selectStore(int storeId) =>
      emit(state.copyWith(storeId: storeId, draftError: null));

  void selectPaymentMethod(PaymentMethod method) =>
      emit(state.copyWith(paymentMethod: method, draftError: null));

  /// Проверить форму и создать заказ. Пока заказ создаётся, повторные
  /// вызовы (двойное нажатие) ничего не делают.
  Future<void> placeOrder({
    required int userId,
    required List<CartItem> items,
    required String address,
  }) async {
    if (state.isSubmitting || state.options == null) return;
    final draft = OrderDraft(
      userId: userId,
      deliveryType: state.deliveryType,
      storeId: state.storeId,
      storeAddress: _storeAddress(state.storeId),
      address: address,
      paymentMethod: state.paymentMethod,
      items: items,
    );
    final OrderDraftError? error = OrderDraftValidator.validate(
      draft,
      cashOnDeliveryEnabled: state.cashOnDeliveryEnabled,
    );
    if (error != null) {
      emit(state.copyWith(draftError: error));
      return;
    }
    emit(
      state.copyWith(isSubmitting: true, draftError: null, submitFailure: null),
    );
    final result = await _placeOrder(draft);
    if (isClosed) return;
    switch (result) {
      case Success(:final value):
        // Не ждём: уведомление не должно задерживать переход к оплате.
        unawaited(_notifyOrderCreated(value));
        emit(state.copyWith(isSubmitting: false, placedOrder: value));
      case Err(:final failure):
        emit(state.copyWith(isSubmitting: false, submitFailure: failure));
    }
  }

  @override
  Future<void> close() async {
    await _networkSubscription.cancel();
    return super.close();
  }
}
