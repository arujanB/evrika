import 'package:freezed_annotation/freezed_annotation.dart';

import 'product_spec_dto.dart';

part 'evrika_product_data_dto.freezed.dart';
part 'evrika_product_data_dto.g.dart';

/// Поле `data` записи `/content?type=product` (свои товары, цены в ₸).
@freezed
abstract class EvrikaProductDataDto with _$EvrikaProductDataDto {
  const factory EvrikaProductDataDto({
    required int productId,
    String? brand,
    @Default('') String title,
    @Default('') String description,
    required num price,
    num? oldPrice,
    @Default(0) int stock,
    @Default('') String dcId,
    @Default(<String>[]) List<String> images,
    @Default(<ProductSpecDto>[]) List<ProductSpecDto> specs,
  }) = _EvrikaProductDataDto;

  factory EvrikaProductDataDto.fromJson(Map<String, dynamic> json) =>
      _$EvrikaProductDataDtoFromJson(json);
}
