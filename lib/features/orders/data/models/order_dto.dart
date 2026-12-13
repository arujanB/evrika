// freezed передаёт аннотацию над factory в сгенерированный класс,
// но анализатор об этом не знает (рецепт из документации freezed).
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_dto.freezed.dart';
part 'order_dto.g.dart';

/// Заказ в формате mockapi `/orders` (README, «Ресурс orders»).
///
/// `explicitToJson`: вложенные DTO превращаются в Map сразу в `toJson`,
/// а `includeIfNull: false` не отправляет пустые поля (например, `id`
/// при создании: его назначит mockapi).
@freezed
abstract class OrderDto with _$OrderDto {
  @JsonSerializable(explicitToJson: true, includeIfNull: false)
  const factory OrderDto({
    String? id,
    required int userId,
    required DateTime createdAt,
    required String status,
    required String paymentMethod,
    required String paymentStatus,
    required String deliveryType,
    int? storeId,
    String? storeAddress,
    String? address,
    required int total,
    @Default(<ShipmentDto>[]) List<ShipmentDto> shipments,
  }) = _OrderDto;

  factory OrderDto.fromJson(Map<String, dynamic> json) =>
      _$OrderDtoFromJson(json);
}

@freezed
abstract class ShipmentDto with _$ShipmentDto {
  @JsonSerializable(explicitToJson: true)
  const factory ShipmentDto({
    required String id,
    required String dcId,
    required String status,
    @Default(<OrderItemDto>[]) List<OrderItemDto> items,
    @Default(<ShipmentHistoryDto>[]) List<ShipmentHistoryDto> history,
  }) = _ShipmentDto;

  factory ShipmentDto.fromJson(Map<String, dynamic> json) =>
      _$ShipmentDtoFromJson(json);
}

@freezed
abstract class OrderItemDto with _$OrderItemDto {
  const factory OrderItemDto({
    required int productId,
    @Default('') String title,
    required int price,
    required int qty,
    String? imageUrl,
  }) = _OrderItemDto;

  factory OrderItemDto.fromJson(Map<String, dynamic> json) =>
      _$OrderItemDtoFromJson(json);
}

/// Запись истории. [data] — данные статуса, формат зависит от [status]
/// (README, «Статусы отправления»).
@freezed
abstract class ShipmentHistoryDto with _$ShipmentHistoryDto {
  const factory ShipmentHistoryDto({
    required String status,
    required DateTime at,
    @Default(<String, dynamic>{}) Map<String, dynamic> data,
  }) = _ShipmentHistoryDto;

  factory ShipmentHistoryDto.fromJson(Map<String, dynamic> json) =>
      _$ShipmentHistoryDtoFromJson(json);
}
