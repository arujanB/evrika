import 'app_routes.dart';

/// Ссылка из данных сервера (баннер, уведомление): `/catalog/tv`,
/// `/product/10001`. Чистый Dart: разбор проверяется unit-тестом.
///
/// Неизвестные ссылки [AppLink.parse] отдаёт как `null`: по тапу ничего
/// не происходит, а не открывается пустой экран.
sealed class AppLink {
  const AppLink();

  static AppLink? parse(String? raw) {
    if (raw == null) return null;
    final Uri? uri = Uri.tryParse(raw.trim());
    // Только пути внутри приложения: без схемы и хоста.
    if (uri == null || uri.hasScheme || uri.hasAuthority) return null;
    final List<String> parts = uri.pathSegments
        .where((s) => s.isNotEmpty)
        .toList();
    if (parts.length != 2) return null;
    final String section = '/${parts[0]}';
    final String value = parts[1];
    if (section == AppRoutes.catalog) return CategoryLink(value);
    if (section == AppRoutes.product) {
      final int? id = int.tryParse(value);
      return id == null || id <= 0 ? null : ProductLink(id);
    }
    return null;
  }
}

/// Товары категории: `/catalog/{categoryId}`.
final class CategoryLink extends AppLink {
  const CategoryLink(this.categoryId);

  final String categoryId;

  @override
  bool operator ==(Object other) =>
      other is CategoryLink && other.categoryId == categoryId;

  @override
  int get hashCode => categoryId.hashCode;
}

/// Карточка товара: `/product/{id}`.
final class ProductLink extends AppLink {
  const ProductLink(this.productId);

  final int productId;

  @override
  bool operator ==(Object other) =>
      other is ProductLink && other.productId == productId;

  @override
  int get hashCode => productId.hashCode;
}
