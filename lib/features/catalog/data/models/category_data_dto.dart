import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_data_dto.freezed.dart';
part 'category_data_dto.g.dart';

/// Поле `data` записи `/content?type=category`:
/// `{ "id": "smartphones", "source": "dummyjson", "slug": "smartphones", "order": 1 }`.
/// Этот же DTO лежит в кэше hive.
@freezed
abstract class CategoryDataDto with _$CategoryDataDto {
  const factory CategoryDataDto({
    required String id,
    required String source,
    String? slug,
    @Default(0) int order,
  }) = _CategoryDataDto;

  factory CategoryDataDto.fromJson(Map<String, dynamic> json) =>
      _$CategoryDataDtoFromJson(json);
}
