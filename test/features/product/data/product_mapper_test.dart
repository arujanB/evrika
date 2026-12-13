import 'package:evrika_shop/features/product/data/mappers/product_mapper.dart';
import 'package:evrika_shop/features/product/data/models/dummy_json_product_dto.dart';
import 'package:evrika_shop/features/product/data/models/evrika_product_data_dto.dart';
import 'package:evrika_shop/features/product/data/models/product_spec_dto.dart';
import 'package:evrika_shop/features/product/domain/entities/product.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('DummyJSON → Product', () {
    const dto = DummyJsonProductDto(
      id: 1,
      title: 'iPhone',
      category: 'smartphones',
      price: 100,
      discountPercentage: 20,
      stock: 5,
      brand: 'Apple',
      sku: 'SKU-1',
      weight: 4,
      dimensions: DummyJsonDimensionsDto(width: 5.5, height: 7, depth: 0.8),
      warrantyInformation: '1 year warranty',
      thumbnail: 'thumb.png',
      images: ['a.png', 'b.png'],
    );

    test('цена ×500 в ₸, старая цена по скидке', () {
      final Product p = dto.toEntity();
      expect(p.price, 50000);
      // 100 / (1 − 0.2) = 125 USD → 62 500 ₸
      expect(p.oldPrice, 62500);
      expect(p.discountPercent, 20);
    });

    test('цена округляется до 10 ₸', () {
      // 12.345 × 500 = 6172.5 → 6170
      expect(dto.copyWith(price: 12.345).toEntity().price, 6170);
      // 12.36 × 500 = 6180 → 6180
      expect(dto.copyWith(price: 12.36).toEntity().price, 6180);
    });

    test('без скидки старой цены нет', () {
      final Product p = dto.copyWith(discountPercentage: 0).toEntity();
      expect(p.oldPrice, isNull);
      expect(p.discountPercent, isNull);
    });

    test('характеристики из brand, sku, weight, dimensions, warranty', () {
      expect(dto.toEntity().specs, const [
        ProductSpec(key: 'brand', value: 'Apple'),
        ProductSpec(key: 'sku', value: 'SKU-1'),
        ProductSpec(key: 'weight', value: '4'),
        ProductSpec(key: 'dimensions', value: '5.5 × 7 × 0.8'),
        ProductSpec(key: 'warranty', value: '1 year warranty'),
      ]);
    });

    test('пустые поля в характеристики не попадают', () {
      const bare = DummyJsonProductDto(id: 2, category: 'laptops', price: 1);
      expect(bare.toEntity().specs, isEmpty);
    });

    test('dcId по категории', () {
      expect(dto.toEntity().dcId, 'dc-almaty');
      expect(
        dto.copyWith(category: 'mobile-accessories').toEntity().dcId,
        'dc-almaty',
      );
      expect(dto.copyWith(category: 'laptops').toEntity().dcId, 'dc-astana');
    });

    test('фото: images, превью — thumbnail; без images — thumbnail', () {
      final Product p = dto.toEntity();
      expect(p.images, ['a.png', 'b.png']);
      expect(p.thumbnailUrl, 'thumb.png');
      final Product noImages = dto.copyWith(images: const []).toEntity();
      expect(noImages.images, ['thumb.png']);
    });
  });

  group('mockapi → Product', () {
    const dto = EvrikaProductDataDto(
      productId: 10001,
      brand: 'LG',
      title: 'LG OLED55C4',
      price: 649990,
      oldPrice: 799990,
      stock: 7,
      dcId: 'dc-astana',
      images: ['1.png', '2.png'],
      specs: [ProductSpecDto(key: 'diagonal', value: '55"')],
    );

    test('цены как есть, бренд первой характеристикой', () {
      final Product p = dto.toEntity();
      expect(p.id, 10001);
      expect(p.price, 649990);
      expect(p.oldPrice, 799990);
      expect(p.thumbnailUrl, '1.png');
      expect(p.specs, const [
        ProductSpec(key: 'brand', value: 'LG'),
        ProductSpec(key: 'diagonal', value: '55"'),
      ]);
    });

    test('старая цена не больше текущей — скидки нет', () {
      expect(dto.copyWith(oldPrice: 649990).toEntity().oldPrice, isNull);
    });
  });

  test('кэш: entity → DTO → entity без потерь', () {
    final Product p = const EvrikaProductDataDto(
      productId: 10001,
      title: 'T',
      price: 10,
      specs: [ProductSpecDto(key: 'k', value: 'v')],
    ).toEntity();
    expect(p.toCacheDto().toEntity(), p);
  });
}
