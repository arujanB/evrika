import 'package:freezed_annotation/freezed_annotation.dart';

part 'dummy_json_product_dto.freezed.dart';
part 'dummy_json_product_dto.g.dart';

/// Товар DummyJSON (`/products/{id}`, элемент списка категории).
/// Берём только нужные поля; цена в USD.
@freezed
abstract class DummyJsonProductDto with _$DummyJsonProductDto {
  const factory DummyJsonProductDto({
    required int id,
    @Default('') String title,
    @Default('') String description,
    @Default('') String category,
    @Default(0) double price,
    @Default(0) double discountPercentage,
    @Default(0) int stock,
    String? brand,
    String? sku,
    num? weight,
    DummyJsonDimensionsDto? dimensions,
    String? warrantyInformation,
    String? thumbnail,
    @Default(<String>[]) List<String> images,
  }) = _DummyJsonProductDto;

  factory DummyJsonProductDto.fromJson(Map<String, dynamic> json) =>
      _$DummyJsonProductDtoFromJson(json);
}

@freezed
abstract class DummyJsonDimensionsDto with _$DummyJsonDimensionsDto {
  const factory DummyJsonDimensionsDto({
    @Default(0) double width,
    @Default(0) double height,
    @Default(0) double depth,
  }) = _DummyJsonDimensionsDto;

  factory DummyJsonDimensionsDto.fromJson(Map<String, dynamic> json) =>
      _$DummyJsonDimensionsDtoFromJson(json);
}
