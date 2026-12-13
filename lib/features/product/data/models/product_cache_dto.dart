import 'package:freezed_annotation/freezed_annotation.dart';

import 'product_spec_dto.dart';

part 'product_cache_dto.freezed.dart';
part 'product_cache_dto.g.dart';

/// Товар в кэше hive. Повторяет entity `Product`: товары приходят
/// из двух источников в разных форматах, а в кэше нужен один.
@freezed
abstract class ProductCacheDto with _$ProductCacheDto {
  const factory ProductCacheDto({
    required int id,
    required String title,
    @Default('') String description,
    String? brand,
    required int price,
    int? oldPrice,
    required int stock,
    @Default(<String>[]) List<String> images,
    String? thumbnailUrl,
    required String dcId,
    @Default(<ProductSpecDto>[]) List<ProductSpecDto> specs,
  }) = _ProductCacheDto;

  factory ProductCacheDto.fromJson(Map<String, dynamic> json) =>
      _$ProductCacheDtoFromJson(json);
}
