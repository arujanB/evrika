import 'package:freezed_annotation/freezed_annotation.dart';

part 'category.freezed.dart';

/// Откуда берутся товары категории.
enum CategorySource {
  /// DummyJSON: `/products/category/{slug}`.
  dummyJson,

  /// Свои товары в mockapi: `/content?type=product&key={id}`.
  evrika,
}

/// Категория каталога. Название не хранится: UI берёт его из ARB по [id].
@freezed
abstract class Category with _$Category {
  const factory Category({
    required String id,
    required CategorySource source,

    /// Slug категории в DummyJSON. Только для [CategorySource.dummyJson].
    String? slug,

    /// Порядок в списке.
    @Default(0) int order,
  }) = _Category;
}
