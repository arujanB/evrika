import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_data_dto.freezed.dart';
part 'notification_data_dto.g.dart';

/// Поле `data` записи `/content?type=notification`:
/// `{ "kind": "promo", "link": "/catalog/tv", "orderId": null,
///    "shipmentId": null, "status": null, "isRead": false }`.
///
/// `null`-поля тоже отправляем (`includeIfNull` по умолчанию): PUT заменяет
/// `data` целиком, и формат записи остаётся как в README.
@freezed
abstract class NotificationDataDto with _$NotificationDataDto {
  const factory NotificationDataDto({
    @Default('') String kind,
    String? link,

    /// Номер заказа — строка, но вручную в mockapi могли записать числом.
    @JsonKey(fromJson: _stringOrNull) String? orderId,
    @JsonKey(fromJson: _stringOrNull) String? shipmentId,
    String? status,
    @Default(false) bool isRead,
  }) = _NotificationDataDto;

  factory NotificationDataDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationDataDtoFromJson(json);
}

String? _stringOrNull(Object? value) => value?.toString();
