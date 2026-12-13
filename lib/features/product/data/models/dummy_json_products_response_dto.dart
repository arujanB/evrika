import 'package:freezed_annotation/freezed_annotation.dart';

import 'dummy_json_product_dto.dart';

part 'dummy_json_products_response_dto.freezed.dart';
part 'dummy_json_products_response_dto.g.dart';

/// Ответ `/products/category/{slug}`: `{ products, total, skip, limit }`.
@freezed
abstract class DummyJsonProductsResponseDto
    with _$DummyJsonProductsResponseDto {
  const factory DummyJsonProductsResponseDto({
    @Default(<DummyJsonProductDto>[]) List<DummyJsonProductDto> products,
    @Default(0) int total,
    @Default(0) int skip,
  }) = _DummyJsonProductsResponseDto;

  factory DummyJsonProductsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$DummyJsonProductsResponseDtoFromJson(json);
}
