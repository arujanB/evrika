// freezed передаёт аннотацию над factory в сгенерированный класс,
// но анализатор об этом не знает (рецепт из документации freezed).
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import 'order_dto.dart';

part 'order_update_dto.freezed.dart';
part 'order_update_dto.g.dart';

/// Тело `PUT /orders/{id}`. mockapi обновляет только переданные поля
/// верхнего уровня, остальные остаются как были. [shipments] заменяется
/// целиком (так работает имитация логистики).
@freezed
abstract class OrderUpdateDto with _$OrderUpdateDto {
  @JsonSerializable(includeIfNull: false, explicitToJson: true)
  const factory OrderUpdateDto({
    String? paymentStatus,
    String? status,
    List<ShipmentDto>? shipments,
  }) = _OrderUpdateDto;

  factory OrderUpdateDto.fromJson(Map<String, dynamic> json) =>
      _$OrderUpdateDtoFromJson(json);
}
