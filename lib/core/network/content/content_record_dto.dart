import 'package:freezed_annotation/freezed_annotation.dart';

part 'content_record_dto.freezed.dart';
part 'content_record_dto.g.dart';

/// Запись ресурса mockapi `/content`: `{ id, type, key, createdAt, data }`.
///
/// Формат [data] зависит от [type], поэтому здесь он остаётся Map:
/// его разбирает DTO нужной фичи (`CategoryDataDto`, `EvrikaProductDataDto`, …).
/// Подробно — README, «Ресурс content».
@freezed
abstract class ContentRecordDto with _$ContentRecordDto {
  const factory ContentRecordDto({
    @Default('') String id,
    required String type,
    @Default('') String key,
    @Default(<String, dynamic>{}) Map<String, dynamic> data,
  }) = _ContentRecordDto;

  factory ContentRecordDto.fromJson(Map<String, dynamic> json) =>
      _$ContentRecordDtoFromJson(json);
}

/// Значения поля `type`.
abstract final class ContentType {
  static const String category = 'category';
  static const String product = 'product';
  static const String config = 'config';
  static const String store = 'store';
}
