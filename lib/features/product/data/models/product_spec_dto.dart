import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_spec_dto.freezed.dart';
part 'product_spec_dto.g.dart';

/// Характеристика `{ "key": "diagonal", "value": "55\"" }`:
/// в данных mockapi и в кэше товара.
@freezed
abstract class ProductSpecDto with _$ProductSpecDto {
  const factory ProductSpecDto({required String key, required String value}) =
      _ProductSpecDto;

  factory ProductSpecDto.fromJson(Map<String, dynamic> json) =>
      _$ProductSpecDtoFromJson(json);
}
