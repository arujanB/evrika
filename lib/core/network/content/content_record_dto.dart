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

    /// ISO-8601. Нужен для сортировки уведомлений; у справочников может не быть.
    String? createdAt,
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
  static const String banner = 'banner';
  static const String notification = 'notification';
}

/// Тело `POST /content`: новая запись без `id` (его назначит mockapi).
@freezed
abstract class ContentRecordRequestDto with _$ContentRecordRequestDto {
  const factory ContentRecordRequestDto({
    required String type,
    required String key,
    required String createdAt,
    required Map<String, dynamic> data,
  }) = _ContentRecordRequestDto;

  factory ContentRecordRequestDto.fromJson(Map<String, dynamic> json) =>
      _$ContentRecordRequestDtoFromJson(json);
}

/// Тело `PUT /content/{id}`: заменить только `data`.
/// mockapi обновляет переданные поля верхнего уровня, а вложенный объект
/// заменяет **целиком** — поэтому `data` отправляем полностью.
@freezed
abstract class ContentDataUpdateDto with _$ContentDataUpdateDto {
  const factory ContentDataUpdateDto({required Map<String, dynamic> data}) =
      _ContentDataUpdateDto;

  factory ContentDataUpdateDto.fromJson(Map<String, dynamic> json) =>
      _$ContentDataUpdateDtoFromJson(json);
}

/// Значения `sortBy`/`order` mockapi.
abstract final class ContentSort {
  static const String createdAt = 'createdAt';
  static const String desc = 'desc';
}
