import '../../domain/entities/category.dart';
import '../models/category_data_dto.dart';

extension CategoryDataDtoMapper on CategoryDataDto {
  /// `null` — запись нельзя показать: неизвестный `source`
  /// или у DummyJSON-категории нет `slug`. Такие записи пропускаем.
  Category? toEntity() {
    final String? slug = this.slug;
    return switch (source) {
      'dummyjson' when slug != null && slug.isNotEmpty => Category(
        id: id,
        source: CategorySource.dummyJson,
        slug: slug,
        order: order,
      ),
      'evrika' => Category(id: id, source: CategorySource.evrika, order: order),
      _ => null,
    };
  }
}
