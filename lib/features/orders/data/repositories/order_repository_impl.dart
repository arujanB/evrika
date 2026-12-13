import 'dart:collection';

import 'package:dio/dio.dart';
// `hide Order`: в injectable есть своя аннотация Order (порядок регистрации).
import 'package:injectable/injectable.dart' hide Order;

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/dio_error_mapper.dart';
import '../../../../core/utils/clock.dart';
import '../../../cart/domain/entities/cart_item.dart';
import '../../domain/entities/order.dart';
import '../../domain/entities/order_draft.dart';
import '../../domain/entities/order_enums.dart';
import '../../domain/repositories/order_repository.dart';
import '../datasources/orders_remote_data_source.dart';
import '../mappers/order_mapper.dart';
import '../models/order_dto.dart';
import '../models/order_update_dto.dart';

/// Заказы в mockapi. Своего бэкенда нет, поэтому то, что делал бы сервер
/// (начальные статусы, разбиение на отправления, сумма), делаем здесь.
@LazySingleton(as: OrderRepository)
class OrderRepositoryImpl implements OrderRepository {
  const OrderRepositoryImpl(this._remote, this._clock);

  final OrdersRemoteDataSource _remote;
  final Clock _clock;

  @override
  Future<Result<Order>> createOrder(OrderDraft draft) =>
      _call(() => _remote.createOrder(buildOrderDto(draft, _clock.now())));

  @override
  Future<Result<Order>> getOrder(String id) =>
      _call(() => _remote.getOrder(id));

  @override
  Future<Result<Order>> updatePaymentStatus(String id, PaymentStatus status) =>
      _call(
        () => _remote.updateOrder(
          id,
          OrderUpdateDto(
            paymentStatus: OrderCodes.paymentStatus[status],
            // Оплачен — в обработку; иначе заказ всё ещё ждёт оплаты.
            status:
                OrderCodes.orderStatus[status == PaymentStatus.paid
                    ? OrderStatus.processing
                    : OrderStatus.awaitingPayment],
          ),
        ),
      );

  /// Тело `POST /orders`. Открыто для тестов.
  ///
  /// - позиции группируются по `dcId` в отправления (порядок — как в корзине),
  ///   у каждого статус `created` и одна запись истории;
  /// - карта и QR: заказ ждёт оплаты; при получении — сразу в обработку.
  static OrderDto buildOrderDto(OrderDraft draft, DateTime now) {
    final DateTime at = now.toUtc();
    // LinkedHashMap помнит порядок добавления ключей.
    final LinkedHashMap<String, List<CartItem>> byDc = LinkedHashMap();
    for (final CartItem item in draft.items) {
      byDc.putIfAbsent(item.dcId, () => []).add(item);
    }
    final String created = OrderCodes.shipmentStatus[ShipmentStatus.created]!;
    final bool payNow = draft.paymentMethod != PaymentMethod.cash;
    return OrderDto(
      userId: draft.userId,
      createdAt: at,
      status:
          OrderCodes.orderStatus[payNow
              ? OrderStatus.awaitingPayment
              : OrderStatus.processing]!,
      paymentMethod: OrderCodes.paymentMethod[draft.paymentMethod]!,
      paymentStatus: OrderCodes.paymentStatus[PaymentStatus.pending]!,
      deliveryType: OrderCodes.deliveryType[draft.deliveryType]!,
      storeId: draft.deliveryType == DeliveryType.pickup ? draft.storeId : null,
      address: draft.deliveryType == DeliveryType.delivery
          ? draft.address
          : null,
      total: draft.items.fold(0, (sum, i) => sum + i.total),
      shipments: [
        for (final (int index, MapEntry<String, List<CartItem>> group)
            in byDc.entries.indexed)
          ShipmentDto(
            id: '${index + 1}',
            dcId: group.key,
            status: created,
            items: [
              for (final CartItem i in group.value)
                OrderItemDto(
                  productId: i.productId,
                  title: i.title,
                  price: i.price,
                  qty: i.quantity,
                  imageUrl: i.imageUrl,
                ),
            ],
            history: [ShipmentHistoryDto(status: created, at: at)],
          ),
      ],
    );
  }

  Future<Result<Order>> _call(Future<OrderDto> Function() request) async {
    try {
      return Success((await request()).toEntity());
    } on DioException catch (e) {
      return Err(mapDioException(e));
    } catch (e) {
      // Ответ не в ожидаемом формате.
      return Err(ServerFailure(cause: e));
    }
  }
}
