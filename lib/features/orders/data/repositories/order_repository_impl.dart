import 'dart:collection';

import 'package:dio/dio.dart';
// `hide Order`: в injectable есть своя аннотация Order (порядок регистрации).
import 'package:injectable/injectable.dart' hide Order;

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/dio_error_mapper.dart';
import '../../../../core/storage/cache_codec.dart';
import '../../../../core/storage/cached.dart';
import '../../../../core/utils/clock.dart';
import '../../../cart/domain/entities/cart_item.dart';
import '../../domain/entities/order.dart';
import '../../domain/entities/order_draft.dart';
import '../../domain/entities/order_enums.dart';
import '../../domain/repositories/order_repository.dart';
import '../datasources/orders_local_data_source.dart';
import '../datasources/orders_remote_data_source.dart';
import '../logistics/logistics_simulator.dart';
import '../mappers/order_mapper.dart';
import '../models/order_dto.dart';
import '../models/order_update_dto.dart';
import '../orders_changes.dart';

/// Заказы в mockapi. Своего бэкенда нет, поэтому то, что делал бы сервер
/// (начальные статусы, разбиение на отправления, сумма, движение
/// отправлений по статусам), делаем здесь.
@LazySingleton(as: OrderRepository)
class OrderRepositoryImpl implements OrderRepository {
  const OrderRepositoryImpl(
    this._remote,
    this._local,
    this._simulator,
    this._changes,
    this._clock,
  );

  final OrdersRemoteDataSource _remote;
  final OrdersLocalDataSource _local;
  final LogisticsSimulator _simulator;
  final OrdersChanges _changes;
  final Clock _clock;

  @override
  Future<Result<Order>> createOrder(OrderDraft draft) => _notifyOnSuccess(
    _call(() => _remote.createOrder(buildOrderDto(draft, _clock.now()))),
  );

  @override
  Future<Result<Order>> getOrder(String id) =>
      _call(() => _remote.getOrder(id));

  @override
  Future<Result<Order>> updatePaymentStatus(String id, PaymentStatus status) =>
      _notifyOnSuccess(
        _call(() => _remote.updateOrder(id, paymentStatusUpdate(status))),
      );

  @override
  Stream<void> watchChanges() => _changes.stream;

  @override
  Future<Result<Cached<List<Order>>?>> getCachedOrders(int userId) async {
    try {
      final String? raw = _local.readList(userId);
      if (raw == null) return const Success(null);
      final decoded = _decodeList(raw);
      if (decoded == null) return const Success(null);
      return Success(Cached(_toEntities(decoded.dtos), decoded.savedAt));
    } catch (e) {
      // Ошибка hive или испорченная запись.
      return Err(CacheFailure(e));
    }
  }

  @override
  Future<Result<Cached<List<Order>>>> fetchOrders(int userId) async {
    List<OrderDto> dtos;
    try {
      final List<OrderDto> found = await _remote.getOrders(
        userId: userId,
        sortBy: 'createdAt',
        order: 'desc',
      );
      // mockapi ищет подстроку — перепроверяем точное совпадение.
      dtos = [
        for (final OrderDto d in found)
          if (d.userId == userId) d,
      ];
    } on DioException catch (e) {
      // mockapi отвечает 404, если заказов по фильтру нет.
      if (e.response?.statusCode == 404) {
        dtos = const [];
      } else {
        return Err(mapDioException(e));
      }
    } catch (e) {
      return Err(ServerFailure(cause: e));
    }

    dtos = await Future.wait(dtos.map(_advanceLogistics));
    final DateTime now = _clock.now();
    try {
      await _local.writeList(
        userId,
        CacheCodec.encode(now, [for (final d in dtos) d.toJson()]),
      );
    } catch (_) {
      // Кэш не обновился — не страшно: свежие данные уже есть.
    }
    return Success(Cached(_toEntities(dtos), now));
  }

  @override
  Future<Result<Cached<Order>?>> getCachedOrder(String id) async {
    try {
      final String? raw = _local.readItem(id);
      if (raw != null) {
        final decoded = CacheCodec.decode(raw);
        final Object? payload = decoded?.payload;
        if (decoded != null && payload is Map<String, dynamic>) {
          return Success(
            Cached(OrderDto.fromJson(payload).toEntity(), decoded.savedAt),
          );
        }
      }
      // Заказ ещё не открывали — ищем в закэшированных списках.
      for (final String list in _local.readAllLists()) {
        final decoded = _decodeList(list);
        if (decoded == null) continue;
        for (final OrderDto d in decoded.dtos) {
          if (d.id == id) return Success(Cached(d.toEntity(), decoded.savedAt));
        }
      }
      return const Success(null);
    } catch (e) {
      return Err(CacheFailure(e));
    }
  }

  @override
  Future<Result<Cached<Order>>> fetchOrder(String id) async {
    OrderDto dto;
    try {
      dto = await _remote.getOrder(id);
    } on DioException catch (e) {
      return Err(mapDioException(e));
    } catch (e) {
      return Err(ServerFailure(cause: e));
    }

    dto = await _advanceLogistics(dto);
    final DateTime now = _clock.now();
    try {
      await _local.writeItem(id, CacheCodec.encode(now, dto.toJson()));
    } catch (_) {
      // Кэш не обновился — не страшно.
    }
    return Success(Cached(dto.toEntity(), now));
  }

  /// Имитация логистики: если пора, двигаем отправления и сохраняем
  /// через `PUT /orders/{id}`. PUT не удался — отдаём заказ как был,
  /// следующее обновление попробует снова.
  Future<OrderDto> _advanceLogistics(OrderDto dto) async {
    final String? id = dto.id;
    final OrderDto? moved = _simulator.advance(dto, _clock.now());
    if (id == null || moved == null) return dto;
    try {
      return await _remote.updateOrder(
        id,
        OrderUpdateDto(
          status: moved.status,
          paymentStatus: moved.paymentStatus,
          shipments: moved.shipments,
        ),
      );
    } catch (_) {
      return dto;
    }
  }

  /// Список из кэша. `null` — запись не в нашем формате.
  static ({DateTime savedAt, List<OrderDto> dtos})? _decodeList(String raw) {
    final decoded = CacheCodec.decode(raw);
    final Object? payload = decoded?.payload;
    if (decoded == null || payload is! List<Object?>) return null;
    return (
      savedAt: decoded.savedAt,
      dtos: [
        for (final Object? item in payload)
          OrderDto.fromJson(item as Map<String, dynamic>),
      ],
    );
  }

  /// DTO → entity, новые заказы сверху.
  static List<Order> _toEntities(List<OrderDto> dtos) {
    final List<Order> orders = [for (final d in dtos) d.toEntity()];
    orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return orders;
  }

  Future<Result<Order>> _notifyOnSuccess(Future<Result<Order>> request) async {
    final Result<Order> result = await request;
    if (result is Success<Order>) _changes.notify();
    return result;
  }

  /// Тело `POST /orders`. Открыто для тестов.
  ///
  /// - позиции группируются по `dcId` в отправления (порядок — как в корзине),
  ///   у каждого статус `accepted` и одна запись истории с датой заказа;
  /// - карта и QR: заказ ждёт оплаты; при получении — сразу в обработку.
  static OrderDto buildOrderDto(OrderDraft draft, DateTime now) {
    final DateTime at = now.toUtc();
    // LinkedHashMap помнит порядок добавления ключей.
    final LinkedHashMap<String, List<CartItem>> byDc = LinkedHashMap();
    for (final CartItem item in draft.items) {
      byDc.putIfAbsent(item.dcId, () => []).add(item);
    }
    final String accepted = OrderCodes.shipmentStatus(ShipmentStatus.accepted);
    final ShipmentHistoryDto acceptedEntry = ShipmentHistoryDto(
      status: accepted,
      at: at,
      data: ShipmentDetailsCodec.toData(
        // Номер не сохраняется (см. `ShipmentDetailsCodec.toData`).
        ShipmentStatusDetails.accepted(orderNumber: '', orderedAt: at),
      ),
    );
    final bool payNow = draft.paymentMethod != PaymentMethod.cash;
    return OrderDto(
      userId: draft.userId,
      createdAt: at,
      status: OrderCodes.orderStatus(
        payNow ? OrderStatus.awaitingPayment : OrderStatus.processing,
      ),
      paymentMethod: OrderCodes.paymentMethod(draft.paymentMethod),
      paymentStatus: OrderCodes.paymentStatus(PaymentStatus.pending),
      deliveryType: OrderCodes.deliveryType(draft.deliveryType),
      storeId: draft.deliveryType == DeliveryType.pickup ? draft.storeId : null,
      storeAddress: draft.deliveryType == DeliveryType.pickup
          ? draft.storeAddress
          : null,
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
            status: accepted,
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
            history: [acceptedEntry],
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
