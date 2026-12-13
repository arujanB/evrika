import '../../domain/entities/product.dart';
import '../models/dummy_json_product_dto.dart';
import '../models/evrika_product_data_dto.dart';
import '../models/product_cache_dto.dart';
import '../models/product_spec_dto.dart';

/// Правила маппинга — README, «Маппинг товаров DummyJSON в entity».
abstract final class ProductMapping {
  /// Курс для демо: 1 USD = 500 ₸.
  static const int tengePerUsd = 500;

  /// ID своих товаров начинаются с этого числа (DummyJSON: 1–194).
  static const int evrikaIdStart = 10000;

  static const String dcAlmaty = 'dc-almaty';
  static const String dcAstana = 'dc-astana';

  /// USD → ₸ с округлением до 10.
  static int usdToTenge(num usd) => roundTo10(usd * tengePerUsd);

  static int roundTo10(num value) => (value / 10).round() * 10;

  /// Ноутбуки везут из Астаны, остальное (смартфоны, аксессуары) — из Алматы.
  static String dcForDummyJsonCategory(String category) =>
      category == 'laptops' ? dcAstana : dcAlmaty;

  /// Число без лишнего `.0`: `5.0` → `5`, `5.29` → `5.29`.
  static String formatNumber(num value) =>
      value == value.roundToDouble() ? '${value.round()}' : '$value';
}

extension DummyJsonProductDtoMapper on DummyJsonProductDto {
  Product toEntity() {
    final int tenge = ProductMapping.usdToTenge(price);
    final double discount = discountPercentage;
    // Старая цена в ₸ — от цены в USD, чтобы округление не накапливалось.
    final int? old = discount > 0 && discount < 100
        ? ProductMapping.usdToTenge(price / (1 - discount / 100))
        : null;
    final List<String> photos = images.isNotEmpty ? images : [?thumbnail];
    return Product(
      id: id,
      title: title,
      description: description,
      brand: brand,
      price: tenge,
      oldPrice: old != null && old > tenge ? old : null,
      stock: stock,
      images: photos,
      thumbnailUrl: thumbnail ?? (photos.isEmpty ? null : photos.first),
      dcId: ProductMapping.dcForDummyJsonCategory(category),
      specs: _specs(),
    );
  }

  List<ProductSpec> _specs() {
    final DummyJsonDimensionsDto? d = dimensions;
    final num? w = weight;
    return [
      if (brand case final String b when b.isNotEmpty)
        ProductSpec(key: 'brand', value: b),
      if (sku case final String s when s.isNotEmpty)
        ProductSpec(key: 'sku', value: s),
      if (w != null)
        ProductSpec(key: 'weight', value: ProductMapping.formatNumber(w)),
      if (d != null)
        ProductSpec(
          key: 'dimensions',
          value: [
            d.width,
            d.height,
            d.depth,
          ].map(ProductMapping.formatNumber).join(' × '),
        ),
      if (warrantyInformation case final String wi when wi.isNotEmpty)
        ProductSpec(key: 'warranty', value: wi),
    ];
  }
}

extension EvrikaProductDataDtoMapper on EvrikaProductDataDto {
  Product toEntity() {
    final int current = price.round();
    final int? old = oldPrice?.round();
    return Product(
      id: productId,
      title: title,
      description: description,
      brand: brand,
      price: current,
      oldPrice: old != null && old > current ? old : null,
      stock: stock,
      images: images,
      thumbnailUrl: images.isEmpty ? null : images.first,
      dcId: dcId,
      // Бренд первой строкой, как у товаров DummyJSON.
      specs: [
        if (brand case final String b when b.isNotEmpty)
          ProductSpec(key: 'brand', value: b),
        for (final ProductSpecDto s in specs)
          ProductSpec(key: s.key, value: s.value),
      ],
    );
  }
}

extension ProductCacheDtoMapper on ProductCacheDto {
  Product toEntity() => Product(
    id: id,
    title: title,
    description: description,
    brand: brand,
    price: price,
    oldPrice: oldPrice,
    stock: stock,
    images: images,
    thumbnailUrl: thumbnailUrl,
    dcId: dcId,
    specs: [
      for (final ProductSpecDto s in specs)
        ProductSpec(key: s.key, value: s.value),
    ],
  );
}

extension ProductToCacheMapper on Product {
  ProductCacheDto toCacheDto() => ProductCacheDto(
    id: id,
    title: title,
    description: description,
    brand: brand,
    price: price,
    oldPrice: oldPrice,
    stock: stock,
    images: images,
    thumbnailUrl: thumbnailUrl,
    dcId: dcId,
    specs: [
      for (final ProductSpec s in specs)
        ProductSpecDto(key: s.key, value: s.value),
    ],
  );
}
